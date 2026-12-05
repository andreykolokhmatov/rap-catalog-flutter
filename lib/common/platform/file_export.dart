// Одна из двух реализаций `saveTextFile`: в браузере `dart:io` нет,
// на остальных платформах нет `package:web`.
export 'file_export_io.dart'
    if (dart.library.js_interop) 'file_export_web.dart';
