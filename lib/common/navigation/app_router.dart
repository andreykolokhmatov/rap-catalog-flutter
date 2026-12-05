import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';

import '../../features/artist/presentation/view/artist_detail_screen.dart';
import '../../features/artist/presentation/view/artist_list_screen.dart';
import '../../features/artist/presentation/view/favorites_screen.dart';
import 'app_routes.dart';
import 'app_shell.dart';
import 'not_found_screen.dart';
import 'section_home.dart';

abstract final class AppRouter {
  // Один экземпляр на всё приложение: при смене темы и языка стек экранов не теряется.
  static final router = GoRouter(
    initialLocation: AppRoutes.list,
    errorBuilder: (context, state) => const NotFoundScreen(),
    routes: [
      // Список, избранное и деталь — внутри одного каркаса: он решает, стоят
      // они рядом или друг поверх друга.
      ShellRoute(
        builder: (context, state, child) =>
            AppShell(state: state, child: child),
        routes: [
          GoRoute(
            path: AppRoutes.list,
            builder: (context, state) =>
                const SectionHome(section: ArtistListScreen()),
            routes: [_detail(inFavorites: false)],
          ),
          GoRoute(
            path: AppRoutes.favorites,
            builder: (context, state) =>
                const SectionHome(section: FavoritesScreen()),
            routes: [_detail(inFavorites: true)],
          ),
        ],
      ),
    ],
  );

  static GoRoute _detail({required bool inFavorites}) => GoRoute(
    path: AppRoutes.artistDetail,
    builder: (context, state) {
      final id = state.pathParameters[AppRoutes.artistIdParam]!;
      // Ключ по номеру: иначе при переходе на другую запись go_router оставит
      // прежний экран, и справа будет висеть старая деталь.
      return ArtistDetailScreen(
        key: ValueKey(id),
        artistId: id,
        inFavorites: inFavorites,
      );
    },
  );
}
