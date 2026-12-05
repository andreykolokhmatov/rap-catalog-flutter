import '../../../common/network/load_exception.dart';
import '../domain/artist_model.dart';
import '../domain/artist_page.dart';
import '../domain/fetched.dart';
import '../domain/i_artist_repository.dart';
import 'data_sources/i_artist_data_source.dart';
import 'data_sources/i_local_artist_data_source.dart';
import 'dto/stored_artist_dto.dart';
import 'mappers/artist_mapper.dart';
import 'mappers/stored_artist_mapper.dart';
import 'mappers/wiki_mapper.dart';

/// Сеть ответила — сохраняет и отдаёт. Нет связи или таймаут — отдаёт
/// сохранённое с `fromCache`. Сохранённого нет — бросает ошибку связи дальше.
/// Ответ сервера с ошибкой (404, 503) сохранённым не подменяется: сервер
/// ответил, и экран должен это показать.
class ArtistRepository implements IArtistRepository {
  const ArtistRepository(this._dataSource, this._local);

  /// Сколько последних открытых карточек хранить для показа без сети.
  static const _maxSavedDetails = 50;

  final IArtistDataSource _dataSource;
  final ILocalArtistDataSource _local;

  @override
  Future<Fetched<ArtistPage>> getArtists({
    String query = '',
    int offset = 0,
  }) async {
    try {
      final page = await _loadArtists(query, offset);
      // Каждая страница сохраняется сразу: без сети список читается из
      // хранилища, и докуда долистали — дотуда он и будет.
      if (query.trim().isEmpty) await _saveCatalogPage(page, offset);
      return Fetched(page);
    } on ConnectionLoadException {
      final saved = await _savedArtists(query, offset);
      if (saved == null) rethrow;
      return Fetched(saved, fromCache: true);
    }
  }

  @override
  Future<Fetched<ArtistModel>?> getArtist(String id) async {
    try {
      final artist = await _loadArtist(id);
      if (artist == null) return null;
      await _saveDetail(artist);
      return Fetched(artist);
    } on ConnectionLoadException {
      final saved = await _savedArtist(id);
      if (saved == null) rethrow;
      return Fetched(saved, fromCache: true);
    }
  }

  Future<ArtistPage> _loadArtists(String query, int offset) async {
    final dto = await _dataSource.searchArtists(
      name: query,
      limit: IArtistRepository.pageSize,
      offset: offset,
    );
    final photos = await _photos([for (final a in dto.artists) a.id]);
    return ArtistPage(
      artists: [
        for (final artist in dto.artists) artist.toModel(photos: photos),
      ],
      total: dto.count,
    );
  }

  Future<ArtistModel?> _loadArtist(String id) async {
    try {
      final dto = await _dataSource.getArtist(id);
      // Справка и фото с разных серверов: оба запроса уходят сразу, ждём оба.
      final biographies = _biographies(dto.wikidataId);
      final photos = _photos(dto.photoIds);
      final (:en, :ru) = await biographies;
      return dto.toModel(biography: en, biographyRu: ru, photos: await photos);
    } on NotFoundLoadException {
      return null;
    }
  }

  Future<void> _saveCatalogPage(ArtistPage page, int offset) async {
    final saved = offset == 0 ? null : await _local.readCatalog();
    final seen = <String>{};
    final artists = [
      ...?saved?.artists,
      for (final artist in page.artists) artist.toStored(),
    ].where((artist) => seen.add(artist.id)).toList();
    await _local.writeCatalog(
      StoredCatalogDto(total: page.total, artists: artists),
    );
  }

  Future<void> _saveDetail(ArtistModel artist) async {
    final saved = await _local.readDetails();
    await _local.writeDetails(
      [
        artist.toStored(),
        ...saved.where((other) => other.id != artist.id),
      ].take(_maxSavedDetails).toList(),
    );
  }

  /// Страница из сохранённого. Поиск идёт по всему, что есть на устройстве:
  /// каталог, открытые карточки, избранное. `null` — показать нечего.
  Future<ArtistPage?> _savedArtists(String query, int offset) async {
    final words = query.toLowerCase().split(RegExp(r'\s+'))
      ..removeWhere((w) => w.isEmpty);
    final catalog = (await _local.readCatalog())?.artists ?? const [];
    final pool = words.isEmpty
        ? catalog
        : [
            ...catalog,
            ...await _local.readDetails(),
            ...await _local.readFavorites(),
          ];
    final seen = <String>{};
    final found = [
      for (final artist in pool)
        if (_matches(artist.name, words) && seen.add(artist.id))
          artist.toModel(),
    ];
    final page = found.skip(offset).take(IArtistRepository.pageSize).toList();
    if (page.isEmpty) return null;
    // total — сколько сохранено: дальше сохранённого листать без сети некуда.
    return ArtistPage(artists: page, total: found.length);
  }

  /// Как запрос к MusicBrainz: каждое слово — начало какого-то слова в имени.
  static bool _matches(String name, List<String> words) {
    final nameWords = name.toLowerCase().split(RegExp(r'\s+'));
    return words.every((w) => nameWords.any((n) => n.startsWith(w)));
  }

  /// Полная карточка, если её открывали; иначе запись из избранного или
  /// краткая из каталога — лучше, чем ошибка.
  Future<ArtistModel?> _savedArtist(String id) async {
    for (final source in [
      _local.readDetails,
      _local.readFavorites,
      () async =>
          (await _local.readCatalog())?.artists ?? const <StoredArtistDto>[],
    ]) {
      for (final artist in await source()) {
        if (artist.id == id) return artist.toModel();
      }
    }
    return null;
  }

  /// MBID → адрес фото с Викисклада. Как и справка, фото — дополнение: без него
  /// рисуется буквенная плитка, поэтому сбой не валит список.
  Future<Map<String, String>> _photos(List<String> ids) async {
    try {
      final dto = await _dataSource.getImages(ids);
      return dto.toPhotoUrls();
    } on LoadException {
      return const {};
    }
  }

  /// Первые абзацы статей английской и русской Википедии, грузятся параллельно.
  Future<({String en, String ru})> _biographies(String? wikidataId) async {
    if (wikidataId == null) return (en: '', ru: '');
    try {
      final entities = await _dataSource.getSitelinks(
        wikidataId,
        wikis: const ['enwiki', 'ruwiki'],
      );
      final sitelinks = entities.entities[wikidataId]?.sitelinks ?? const {};
      Future<String> extract(String lang) async {
        final title = sitelinks['${lang}wiki']?.title;
        if (title == null) return '';
        final summary = await _dataSource.getSummary(lang: lang, title: title);
        return summary.extract ?? '';
      }

      // Future.wait бросает исходную ошибку, а не ParallelWaitError, как у (a, b).wait.
      final [en, ru] = await Future.wait([extract('en'), extract('ru')]);
      return (en: en, ru: ru);
    } on LoadException {
      // Справка — дополнение с другого сервера: без неё деталь всё равно полная,
      // поэтому её сбой не валит экран. Сбой самого MusicBrainz идёт наверх.
      return (en: '', ru: '');
    }
  }
}
