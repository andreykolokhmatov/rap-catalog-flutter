// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'stored_artist_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

StoredCatalogDto _$StoredCatalogDtoFromJson(Map<String, dynamic> json) =>
    $checkedCreate('StoredCatalogDto', json, ($checkedConvert) {
      final val = StoredCatalogDto(
        total: $checkedConvert('total', (v) => (v as num).toInt()),
        artists: $checkedConvert(
          'artists',
          (v) => (v as List<dynamic>)
              .map((e) => StoredArtistDto.fromJson(e as Map<String, dynamic>))
              .toList(),
        ),
      );
      return val;
    });

Map<String, dynamic> _$StoredCatalogDtoToJson(StoredCatalogDto instance) =>
    <String, dynamic>{
      'total': instance.total,
      'artists': instance.artists.map((e) => e.toJson()).toList(),
    };

StoredArtistDto _$StoredArtistDtoFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('StoredArtistDto', json, ($checkedConvert) {
  final val = StoredArtistDto(
    id: $checkedConvert('id', (v) => v as String),
    name: $checkedConvert('name', (v) => v as String),
    sortName: $checkedConvert('sortName', (v) => v as String? ?? ''),
    disambiguation: $checkedConvert(
      'disambiguation',
      (v) => v as String? ?? '',
    ),
    type: $checkedConvert('type', (v) => v as String? ?? ''),
    country: $checkedConvert('country', (v) => v as String? ?? ''),
    area: $checkedConvert('area', (v) => v as String? ?? ''),
    beginArea: $checkedConvert('beginArea', (v) => v as String? ?? ''),
    lifeSpanBegin: $checkedConvert('lifeSpanBegin', (v) => v as String? ?? ''),
    lifeSpanEnd: $checkedConvert('lifeSpanEnd', (v) => v as String? ?? ''),
    ended: $checkedConvert('ended', (v) => v as bool? ?? false),
    genres: $checkedConvert(
      'genres',
      (v) =>
          (v as List<dynamic>?)?.map((e) => e as String).toList() ?? const [],
    ),
    tags: $checkedConvert(
      'tags',
      (v) =>
          (v as List<dynamic>?)
              ?.map((e) => StoredTagDto.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
    ),
    aliases: $checkedConvert(
      'aliases',
      (v) =>
          (v as List<dynamic>?)
              ?.map((e) => StoredAliasDto.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
    ),
    releaseGroups: $checkedConvert(
      'releaseGroups',
      (v) =>
          (v as List<dynamic>?)
              ?.map(
                (e) =>
                    StoredReleaseGroupDto.fromJson(e as Map<String, dynamic>),
              )
              .toList() ??
          const [],
    ),
    related: $checkedConvert(
      'related',
      (v) =>
          (v as List<dynamic>?)
              ?.map((e) => StoredArtistDto.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
    ),
    biography: $checkedConvert('biography', (v) => v as String? ?? ''),
    biographyRu: $checkedConvert('biographyRu', (v) => v as String? ?? ''),
    photoUrl: $checkedConvert('photoUrl', (v) => v as String? ?? ''),
  );
  return val;
});

Map<String, dynamic> _$StoredArtistDtoToJson(StoredArtistDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'sortName': instance.sortName,
      'disambiguation': instance.disambiguation,
      'type': instance.type,
      'country': instance.country,
      'area': instance.area,
      'beginArea': instance.beginArea,
      'lifeSpanBegin': instance.lifeSpanBegin,
      'lifeSpanEnd': instance.lifeSpanEnd,
      'ended': instance.ended,
      'genres': instance.genres,
      'tags': instance.tags.map((e) => e.toJson()).toList(),
      'aliases': instance.aliases.map((e) => e.toJson()).toList(),
      'releaseGroups': instance.releaseGroups.map((e) => e.toJson()).toList(),
      'related': instance.related.map((e) => e.toJson()).toList(),
      'biography': instance.biography,
      'biographyRu': instance.biographyRu,
      'photoUrl': instance.photoUrl,
    };

StoredTagDto _$StoredTagDtoFromJson(Map<String, dynamic> json) =>
    $checkedCreate('StoredTagDto', json, ($checkedConvert) {
      final val = StoredTagDto(
        name: $checkedConvert('name', (v) => v as String),
        count: $checkedConvert('count', (v) => (v as num).toInt()),
      );
      return val;
    });

Map<String, dynamic> _$StoredTagDtoToJson(StoredTagDto instance) =>
    <String, dynamic>{'name': instance.name, 'count': instance.count};

StoredAliasDto _$StoredAliasDtoFromJson(Map<String, dynamic> json) =>
    $checkedCreate('StoredAliasDto', json, ($checkedConvert) {
      final val = StoredAliasDto(
        name: $checkedConvert('name', (v) => v as String),
        primary: $checkedConvert('primary', (v) => v as bool? ?? false),
        locale: $checkedConvert('locale', (v) => v as String? ?? ''),
      );
      return val;
    });

Map<String, dynamic> _$StoredAliasDtoToJson(StoredAliasDto instance) =>
    <String, dynamic>{
      'name': instance.name,
      'primary': instance.primary,
      'locale': instance.locale,
    };

StoredReleaseGroupDto _$StoredReleaseGroupDtoFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('StoredReleaseGroupDto', json, ($checkedConvert) {
  final val = StoredReleaseGroupDto(
    id: $checkedConvert('id', (v) => v as String),
    title: $checkedConvert('title', (v) => v as String),
    firstReleaseDate: $checkedConvert(
      'firstReleaseDate',
      (v) => v as String? ?? '',
    ),
    primaryType: $checkedConvert('primaryType', (v) => v as String? ?? ''),
  );
  return val;
});

Map<String, dynamic> _$StoredReleaseGroupDtoToJson(
  StoredReleaseGroupDto instance,
) => <String, dynamic>{
  'id': instance.id,
  'title': instance.title,
  'firstReleaseDate': instance.firstReleaseDate,
  'primaryType': instance.primaryType,
};
