import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'app.dart';
import 'common/settings/settings_storage.dart';

Future<void> main() async {
  // Хранилище — плагин: без привязки к движку его нельзя вызвать до runApp.
  WidgetsFlutterBinding.ensureInitialized();
  // Без этого push не меняет адрес в браузере.
  GoRouter.optionURLReflectsImperativeAPIs = true;
  // Настройки читаются до первого кадра, иначе тема мигнёт.
  final settings = await SettingsStorage.create();
  runApp(App(settingsStorage: settings));
}
