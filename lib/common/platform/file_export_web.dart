import 'dart:js_interop';

import 'package:web/web.dart' as web;

import 'export_result.dart';

/// Отдаёт [content] браузеру как скачивание через временную ссылку.
Future<ExportResult> saveTextFile({
  required String fileName,
  required String content,
  required String mimeType,
}) async {
  try {
    final blob = web.Blob(
      [content.toJS].toJS,
      web.BlobPropertyBag(type: '$mimeType;charset=utf-8'),
    );
    final url = web.URL.createObjectURL(blob);
    final link = web.HTMLAnchorElement()
      ..href = url
      ..download = fileName
      ..style.display = 'none';
    web.document.body!.append(link);
    link.click();
    link.remove();
    web.URL.revokeObjectURL(url);
    return ExportDownloaded(fileName);
  } on Object catch (e) {
    return ExportFailed(e);
  }
}
