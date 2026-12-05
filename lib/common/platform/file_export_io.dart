import 'dart:io';

import 'package:flutter/services.dart';
import 'package:path_provider/path_provider.dart';

import 'export_result.dart';

/// Пишет [content] в папку загрузок, а если её нет — в документы приложения.
Future<ExportResult> saveTextFile({
  required String fileName,
  required String content,
  required String mimeType,
}) async {
  try {
    final dir =
        await getDownloadsDirectory() ??
        await getApplicationDocumentsDirectory();
    await dir.create(recursive: true);
    final file = File('${dir.path}${Platform.pathSeparator}$fileName');
    await file.writeAsString(content, flush: true);
    return ExportSaved(file.path);
  } on MissingPluginException {
    return const ExportUnsupported();
  } on UnsupportedError {
    return const ExportUnsupported();
  } on Exception catch (e) {
    return ExportFailed(e);
  }
}
