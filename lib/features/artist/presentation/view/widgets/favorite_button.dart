import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../l10n/app_localizations.dart';
import '../../../domain/artist_model.dart';
import '../../bloc/favorites/favorites_cubit.dart';

/// Звезда на детали: добавляет запись в избранное или убирает оттуда.
class FavoriteButton extends StatelessWidget {
  const FavoriteButton({super.key, required this.artist});

  final ArtistModel artist;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final isFavorite = context.select(
      (FavoritesCubit c) => c.state.contains(artist.id),
    );
    final cubit = context.read<FavoritesCubit>();
    return isFavorite
        ? FilledButton.icon(
            onPressed: () => cubit.toggle(artist),
            icon: const Icon(Icons.star),
            label: Text(l10n.favoriteRemove),
          )
        : OutlinedButton.icon(
            onPressed: () => cubit.toggle(artist),
            icon: const Icon(Icons.star_outline),
            label: Text(l10n.favoriteAdd),
          );
  }
}
