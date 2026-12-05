import 'dart:convert';

import '../../../common/platform/export_result.dart';
import '../../../common/platform/file_export.dart';
import '../domain/artist_model.dart';
import '../domain/i_favorites_repository.dart';
import 'data_sources/i_local_artist_data_source.dart';
import 'mappers/stored_artist_mapper.dart';

/// Избранное хранится целыми записями, а не номерами: без сети в разделе
/// остаются имена, жанры и фото.
class FavoritesRepository implements IFavoritesRepository {
  const FavoritesRepository(this._local);

  final ILocalArtistDataSource _local;

  @override
  Future<List<ArtistModel>> load() async => [
    for (final artist in await _local.readFavorites()) artist.toModel(),
  ];

  @override
  Future<void> save(List<ArtistModel> artists) =>
      _local.writeFavorites([for (final artist in artists) artist.toStored()]);

  @override
  Future<ExportResult> export(List<ArtistModel> artists) {
    final now = DateTime.now();
    final date = now.toIso8601String().substring(0, 10);
    final content = const JsonEncoder.withIndent('  ').convert({
      'exportedAt': now.toIso8601String(),
      'count': artists.length,
      'artists': [
        for (final artist in artists)
          {
            'name': artist.name,
            'type': artist.type.name,
            if (artist.country.isNotEmpty) 'country': artist.country,
            'genres': [for (final genre in artist.genres) genre.name],
            if (artist.lifeSpanBegin.isNotEmpty) 'begin': artist.lifeSpanBegin,
            'musicbrainz': 'https://musicbrainz.org/artist/${artist.id}',
          },
      ],
    });
    return saveTextFile(
      fileName: 'rap-catalog-favorites-$date.json',
      content: content,
      mimeType: 'application/json',
    );
  }
}
