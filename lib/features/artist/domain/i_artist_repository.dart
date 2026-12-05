import 'artist_model.dart';
import 'artist_page.dart';
import 'fetched.dart';

/// Ошибки загрузки — `LoadException` из `common/network`. Нет сети — отдаёт
/// сохранённое с `fromCache`, а если сохранённого нет, бросает ошибку дальше.
abstract interface class IArtistRepository {
  static const pageSize = 30;

  /// Пустой [query] — весь каталог. [offset] — сколько записей уже загружено.
  Future<Fetched<ArtistPage>> getArtists({String query = '', int offset = 0});

  /// `null` — такой записи нет.
  Future<Fetched<ArtistModel>?> getArtist(String id);
}
