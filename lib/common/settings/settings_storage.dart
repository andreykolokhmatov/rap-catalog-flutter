import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Тема и язык на диске. Создаётся в `main` до `runApp`: значения читаются из
/// кэша синхронно, и первый кадр уже в сохранённой теме.
class SettingsStorage {
  SettingsStorage._(this._prefs);

  static const _themeKey = 'settings.theme';
  static const _localeKey = 'settings.locale';

  final SharedPreferencesWithCache _prefs;

  static Future<SettingsStorage> create() async => SettingsStorage._(
    await SharedPreferencesWithCache.create(
      cacheOptions: const SharedPreferencesWithCacheOptions(
        allowList: {_themeKey, _localeKey},
      ),
    ),
  );

  /// `null` — ещё не сохраняли.
  ThemeMode? get themeMode => switch (_prefs.getString(_themeKey)) {
    'light' => ThemeMode.light,
    'dark' => ThemeMode.dark,
    _ => null,
  };

  /// `null` — ещё не сохраняли.
  Locale? get locale => switch (_prefs.getString(_localeKey)) {
    final code? => Locale(code),
    null => null,
  };

  Future<void> setThemeMode(ThemeMode mode) =>
      _prefs.setString(_themeKey, mode == ThemeMode.light ? 'light' : 'dark');

  Future<void> setLocale(Locale locale) =>
      _prefs.setString(_localeKey, locale.languageCode);
}
