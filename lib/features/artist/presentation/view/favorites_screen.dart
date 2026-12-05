import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../common/navigation/app_routes.dart';
import '../../../../common/widgets/content_frame.dart';
import '../../../../common/widgets/message_view.dart';
import '../../../../l10n/app_localizations.dart';
import '../bloc/favorites/favorites_cubit.dart';
import '../bloc/favorites/favorites_state.dart';
import '../utils/export_result_x.dart';
import 'widgets/related_artist_tile.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  Future<void> _export(BuildContext context) async {
    final messenger = ScaffoldMessenger.of(context);
    final l10n = AppLocalizations.of(context);
    final result = await context.read<FavoritesCubit>().export();
    messenger
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(result.message(l10n)),
          duration: const Duration(seconds: 6),
        ),
      );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);

    return Scaffold(
      body: ContentFrame(
        child: BlocBuilder<FavoritesCubit, FavoritesState>(
          builder: (context, state) {
            if (!state.isLoaded) {
              return const Center(child: CircularProgressIndicator());
            }
            final artists = state.artists;
            return ListView(
              padding: const EdgeInsets.all(20),
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        l10n.favoritesCount(artists.length).toUpperCase(),
                        style: theme.textTheme.labelSmall?.copyWith(
                          color: theme.colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ),
                    FilledButton.tonalIcon(
                      onPressed: artists.isEmpty
                          ? null
                          : () => _export(context),
                      icon: const Icon(Icons.download),
                      label: Text(l10n.actionExport),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                if (artists.isEmpty)
                  MessageView(text: l10n.favoritesEmpty)
                else
                  for (final artist in artists)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: RelatedArtistTile(
                        key: ValueKey(artist.id),
                        artist: artist,
                        onTap: () => context.go(
                          AppRoutes.artist(artist.id, inFavorites: true),
                        ),
                      ),
                    ),
              ],
            );
          },
        ),
      ),
    );
  }
}
