import 'package:equatable/equatable.dart';

import '../../../domain/artist_model.dart';

class FavoritesState extends Equatable {
  const FavoritesState({this.artists = const [], this.isLoaded = false});

  /// Новые сверху.
  final List<ArtistModel> artists;

  /// Избранное уже прочитано из хранилища. До этого раздел не говорит «пусто».
  final bool isLoaded;

  bool contains(String id) => artists.any((artist) => artist.id == id);

  @override
  List<Object?> get props => [artists, isLoaded];
}
