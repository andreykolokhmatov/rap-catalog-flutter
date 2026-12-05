import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../common/network/load_exception.dart';
import '../../../domain/fetched.dart';
import '../../../domain/i_artist_repository.dart';
import 'artist_detail_state.dart';

class ArtistDetailCubit extends Cubit<ArtistDetailState> {
  ArtistDetailCubit(this._repository) : super(const ArtistDetailLoading());

  final IArtistRepository _repository;

  Future<void> load(String id) async {
    emit(const ArtistDetailLoading());
    try {
      final fetched = await _repository.getArtist(id);
      if (isClosed) return;
      emit(switch (fetched) {
        null => const ArtistDetailNotFound(),
        Fetched(data: final artist, :final fromCache) => ArtistDetailLoaded(
          artist: artist,
          related: artist.related,
          fromCache: fromCache,
        ),
      });
    } on LoadException catch (error) {
      if (isClosed) return;
      emit(ArtistDetailError(error));
    }
  }
}
