import 'package:equatable/equatable.dart';

/// Данные из репозитория и откуда они: [fromCache] — сети не было, отдано
/// сохранённое. По флагу экран рисует плашку.
class Fetched<T> extends Equatable {
  const Fetched(this.data, {this.fromCache = false});

  final T data;
  final bool fromCache;

  @override
  List<Object?> get props => [data, fromCache];
}
