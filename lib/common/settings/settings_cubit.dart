import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'settings_state.dart';
import 'settings_storage.dart';

/// Тема и язык. Начальное состояние — из [SettingsStorage], каждое
/// переключение сразу пишется на диск.
class SettingsCubit extends Cubit<SettingsState> {
  SettingsCubit(this._storage)
    : super(
        SettingsState(
          themeMode: _storage.themeMode ?? const SettingsState().themeMode,
          locale: _storage.locale ?? const SettingsState().locale,
        ),
      );

  final SettingsStorage _storage;

  void toggleTheme() {
    final mode = state.isDark ? ThemeMode.light : ThemeMode.dark;
    emit(state.copyWith(themeMode: mode));
    _storage.setThemeMode(mode);
  }

  void toggleLocale() {
    final locale = Locale(state.locale.languageCode == 'ru' ? 'en' : 'ru');
    emit(state.copyWith(locale: locale));
    _storage.setLocale(locale);
  }
}
