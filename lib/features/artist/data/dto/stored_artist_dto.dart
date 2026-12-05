import 'package:json_annotation/json_annotation.dart';

part 'stored_artist_dto.g.dart';

// Формат записи в локальном хранилище. Не совпадает с ответом MusicBrainz:
// здесь уже модель после маппинга — с фото, справкой и связанными.
// Перечисления хранятся строками: неизвестное значение от другой версии
// приложения маппер просто пропустит.

/// Страницы каталога, сохранённые подряд: [total] — сколько записей на сервере.
@JsonSerializable(createToJson: true, explicitToJson: true)
class StoredCatalogDto {
  const StoredCatalogDto({required this.total, required this.artists});

  factory StoredCatalogDto.fromJson(Map<String, dynamic> json) =>
      _$StoredCatalogDtoFromJson(json);

  final int total;
  final List<StoredArtistDto> artists;

  Map<String, dynamic> toJson() => _$StoredCatalogDtoToJson(this);
}

@JsonSerializable(createToJson: true, explicitToJson: true)
class StoredArtistDto {
  const StoredArtistDto({
    required this.id,
    required this.name,
    this.sortName = '',
    this.disambiguation = '',
    this.type = '',
    this.country = '',
    this.area = '',
    this.beginArea = '',
    this.lifeSpanBegin = '',
    this.lifeSpanEnd = '',
    this.ended = false,
    this.genres = const [],
    this.tags = const [],
    this.aliases = const [],
    this.releaseGroups = const [],
    this.related = const [],
    this.biography = '',
    this.biographyRu = '',
    this.photoUrl = '',
  });

  factory StoredArtistDto.fromJson(Map<String, dynamic> json) =>
      _$StoredArtistDtoFromJson(json);

  final String id;
  final String name;
  final String sortName;
  final String disambiguation;
  final String type;
  final String country;
  final String area;
  final String beginArea;
  final String lifeSpanBegin;
  final String lifeSpanEnd;
  final bool ended;
  final List<String> genres;
  final List<StoredTagDto> tags;
  final List<StoredAliasDto> aliases;
  final List<StoredReleaseGroupDto> releaseGroups;
  final List<StoredArtistDto> related;
  final String biography;
  final String biographyRu;
  final String photoUrl;

  Map<String, dynamic> toJson() => _$StoredArtistDtoToJson(this);
}

@JsonSerializable(createToJson: true)
class StoredTagDto {
  const StoredTagDto({required this.name, required this.count});

  factory StoredTagDto.fromJson(Map<String, dynamic> json) =>
      _$StoredTagDtoFromJson(json);

  final String name;
  final int count;

  Map<String, dynamic> toJson() => _$StoredTagDtoToJson(this);
}

@JsonSerializable(createToJson: true)
class StoredAliasDto {
  const StoredAliasDto({
    required this.name,
    this.primary = false,
    this.locale = '',
  });

  factory StoredAliasDto.fromJson(Map<String, dynamic> json) =>
      _$StoredAliasDtoFromJson(json);

  final String name;
  final bool primary;
  final String locale;

  Map<String, dynamic> toJson() => _$StoredAliasDtoToJson(this);
}

@JsonSerializable(createToJson: true)
class StoredReleaseGroupDto {
  const StoredReleaseGroupDto({
    required this.id,
    required this.title,
    this.firstReleaseDate = '',
    this.primaryType = '',
  });

  factory StoredReleaseGroupDto.fromJson(Map<String, dynamic> json) =>
      _$StoredReleaseGroupDtoFromJson(json);

  final String id;
  final String title;
  final String firstReleaseDate;
  final String primaryType;

  Map<String, dynamic> toJson() => _$StoredReleaseGroupDtoToJson(this);
}
