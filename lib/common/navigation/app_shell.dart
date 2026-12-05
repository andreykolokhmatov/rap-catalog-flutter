import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../features/artist/presentation/view/artist_list_screen.dart';
import '../../features/artist/presentation/view/favorites_screen.dart';
import '../layout/app_layout.dart';
import '../layout/two_pane.dart';
import '../widgets/catalog_app_bar.dart';
import 'app_routes.dart';

/// Каркас разделов. Узкое окно — одна колонка: [child] со своим стеком,
/// деталь поверх списка. Широкое — список или избранное слева, справа [child]:
/// деталь или подсказка из [SectionHome].
class AppShell extends StatelessWidget {
  const AppShell({super.key, required this.state, required this.child});

  final GoRouterState state;

  /// Вложенный Navigator с экранами раздела.
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final path = state.uri.path;
    final inFavorites = path.startsWith(AppRoutes.favorites);
    final hasDetail = state.pathParameters.containsKey(AppRoutes.artistIdParam);

    final body = AppLayout.isWide(context)
        ? TwoPane(
            master: inFavorites
                ? const FavoritesScreen()
                : const ArtistListScreen(),
            // Без детали во вложенном Navigator стоит SectionHome с подсказкой.
            detail: child,
          )
        : child;

    return Scaffold(
      appBar: CatalogAppBar(
        // По адресу, а не по canPop(): каркас строится раньше, чем вложенный
        // Navigator узнаёт про новую страницу.
        onBack: hasDetail ? context.pop : null,
        inFavorites: inFavorites,
      ),
      body: body,
    );
  }
}
