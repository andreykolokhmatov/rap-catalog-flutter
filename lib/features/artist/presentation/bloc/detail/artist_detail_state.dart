import 'package:equatable/equatable.dart';

import '../../../../../common/network/load_exception.dart';
import '../../../domain/artist_model.dart';

sealed class ArtistDetailState extends Equatable {
  const ArtistDetailState();

  @override
  List<Object?> get props => [];
}

final class ArtistDetailLoading extends ArtistDetailState {
  const ArtistDetailLoading();
}

final class ArtistDetailLoaded extends ArtistDetailState {
  const ArtistDetailLoaded({
    required this.artist,
    required this.related,
    this.fromCache = false,
  });

  final ArtistModel artist;
  final List<ArtistModel> related;

  /// Сети не было, показана сохранённая карточка.
  final bool fromCache;

  @override
  List<Object?> get props => [artist, related, fromCache];
}

final class ArtistDetailNotFound extends ArtistDetailState {
  const ArtistDetailNotFound();
}

final class ArtistDetailError extends ArtistDetailState {
  const ArtistDetailError(this.error);

  final LoadException error;

  @override
  List<Object?> get props => [error];
}
