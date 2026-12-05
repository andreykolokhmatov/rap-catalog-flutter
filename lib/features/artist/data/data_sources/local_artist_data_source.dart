import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../dto/stored_artist_dto.dart';
import 'i_local_artist_data_source.dart';

/// Каждый список лежит JSON-строкой под своим ключом.
class LocalArtistDataSource implements ILocalArtistDataSource {
  LocalArtistDataSource([SharedPreferencesAsync? prefs])
    : _prefs = prefs ?? SharedPreferencesAsync();

  static const _catalogKey = 'artists.catalog';
  static const _detailsKey = 'artists.details';
  static const _favoritesKey = 'artists.favorites';

  final SharedPreferencesAsync _prefs;

  @override
  Future<StoredCatalogDto?> readCatalog() => _read(
    _catalogKey,
    (json) => StoredCatalogDto.fromJson(json as Map<String, dynamic>),
  );

  @override
  Future<void> writeCatalog(StoredCatalogDto catalog) =>
      _prefs.setString(_catalogKey, jsonEncode(catalog.toJson()));

  @override
  Future<List<StoredArtistDto>> readDetails() async =>
      await _read(_detailsKey, _artists) ?? const [];

  @override
  Future<void> writeDetails(List<StoredArtistDto> details) =>
      _prefs.setString(_detailsKey, jsonEncode(details));

  @override
  Future<List<StoredArtistDto>> readFavorites() async =>
      await _read(_favoritesKey, _artists) ?? const [];

  @override
  Future<void> writeFavorites(List<StoredArtistDto> favorites) =>
      _prefs.setString(_favoritesKey, jsonEncode(favorites));

  static List<StoredArtistDto> _artists(Object? json) => [
    for (final item in json! as List)
      StoredArtistDto.fromJson(item as Map<String, dynamic>),
  ];

  /// Сохранённое могла записать прошлая версия приложения: не разобралось —
  /// значит, сохранённого нет, а не падение на запуске.
  Future<T?> _read<T>(String key, T Function(Object? json) parse) async {
    try {
      final raw = await _prefs.getString(key);
      if (raw == null) return null;
      return parse(jsonDecode(raw));
    } on Exception {
      // FormatException, CheckedFromJsonException, ошибка платформы.
      return null;
    }
    // Не тот тип в JSON вне fromJson: `as List`, `as Map`.
    // ignore: avoid_catching_errors
    on TypeError {
      return null;
    }
  }
}
