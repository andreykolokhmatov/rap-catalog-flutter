import '../../domain/artist_model.dart';
import '../dto/stored_artist_dto.dart';

extension ArtistModelToStored on ArtistModel {
  StoredArtistDto toStored() => StoredArtistDto(
    id: id,
    name: name,
    sortName: sortName,
    disambiguation: disambiguation,
    type: type.name,
    country: country,
    area: area,
    beginArea: beginArea,
    lifeSpanBegin: lifeSpanBegin,
    lifeSpanEnd: lifeSpanEnd,
    ended: ended,
    genres: [for (final genre in genres) genre.name],
    tags: [
      for (final tag in tags) StoredTagDto(name: tag.name, count: tag.count),
    ],
    aliases: [
      for (final alias in aliases)
        StoredAliasDto(
          name: alias.name,
          primary: alias.primary,
          locale: alias.locale,
        ),
    ],
    releaseGroups: [
      for (final release in releaseGroups)
        StoredReleaseGroupDto(
          id: release.id,
          title: release.title,
          firstReleaseDate: release.firstReleaseDate,
          primaryType: release.primaryType,
        ),
    ],
    related: [for (final other in related) other.toStored()],
    biography: biography,
    biographyRu: biographyRu,
    photoUrl: photoUrl,
  );
}

extension StoredArtistDtoMapper on StoredArtistDto {
  static final _types = ArtistType.values.asNameMap();
  static final _genres = Genre.values.asNameMap();

  ArtistModel toModel() => ArtistModel(
    id: id,
    name: name,
    sortName: sortName,
    disambiguation: disambiguation,
    type: _types[type] ?? ArtistType.other,
    country: country,
    area: area,
    beginArea: beginArea,
    lifeSpanBegin: lifeSpanBegin,
    lifeSpanEnd: lifeSpanEnd,
    ended: ended,
    genres: [for (final genre in genres) ?_genres[genre]],
    tags: [for (final tag in tags) TagModel(name: tag.name, count: tag.count)],
    aliases: [
      for (final alias in aliases)
        AliasModel(
          name: alias.name,
          primary: alias.primary,
          locale: alias.locale,
        ),
    ],
    releaseGroups: [
      for (final release in releaseGroups)
        ReleaseGroupModel(
          id: release.id,
          title: release.title,
          firstReleaseDate: release.firstReleaseDate,
          primaryType: release.primaryType,
        ),
    ],
    related: [for (final other in related) other.toModel()],
    biography: biography,
    biographyRu: biographyRu,
    photoUrl: photoUrl,
  );
}
