import '../dto/stored_artist_dto.dart';

/// Сохранённое на устройстве. Чтение никогда не бросает: нет записи, битая
/// или старого формата — `null` или пустой список.
abstract interface class ILocalArtistDataSource {
  Future<StoredCatalogDto?> readCatalog();

  Future<void> writeCatalog(StoredCatalogDto catalog);

  /// Последние открытые карточки, свежие первыми.
  Future<List<StoredArtistDto>> readDetails();

  Future<void> writeDetails(List<StoredArtistDto> details);

  Future<List<StoredArtistDto>> readFavorites();

  Future<void> writeFavorites(List<StoredArtistDto> favorites);
}
