import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../common/platform/export_result.dart';
import '../../../domain/artist_model.dart';
import '../../../domain/i_favorites_repository.dart';
import 'favorites_state.dart';

/// Избранное на всё приложение: звезда на детали и раздел «Избранное»
/// читают одно состояние.
class FavoritesCubit extends Cubit<FavoritesState> {
  FavoritesCubit(this._repository) : super(const FavoritesState());

  final IFavoritesRepository _repository;

  Future<void> load() async {
    final artists = await _repository.load();
    if (isClosed) return;
    emit(FavoritesState(artists: artists, isLoaded: true));
  }

  /// Отмеченную запись снимает, неотмеченную добавляет наверх целиком.
  Future<void> toggle(ArtistModel artist) async {
    final artists = state.contains(artist.id)
        ? [...state.artists.where((other) => other.id != artist.id)]
        : [artist, ...state.artists];
    emit(FavoritesState(artists: artists, isLoaded: true));
    await _repository.save(artists);
  }

  Future<ExportResult> export() => _repository.export(state.artists);
}
