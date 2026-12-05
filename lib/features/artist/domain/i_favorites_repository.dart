import '../../../common/platform/export_result.dart';
import 'artist_model.dart';

abstract interface class IFavoritesRepository {
  /// Сохранённое избранное, новые сверху. Ничего нет или не разобралось — пусто.
  Future<List<ArtistModel>> load();

  Future<void> save(List<ArtistModel> artists);

  /// Файл с избранным: в браузере скачивается, на остальных платформах
  /// пишется в папку загрузок.
  Future<ExportResult> export(List<ArtistModel> artists);
}
