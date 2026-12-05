abstract final class AppRoutes {
  static const list = '/';
  static const favorites = '/favorites';
  static const artistDetail = 'artist/:$artistIdParam';
  static const artistIdParam = 'id';

  /// Деталь открывается внутри своего раздела: из избранного — под
  /// `/favorites`, тогда «назад» и левая колонка остаются в избранном.
  static String artist(String id, {bool inFavorites = false}) =>
      inFavorites ? '$favorites/artist/$id' : '/artist/$id';
}
