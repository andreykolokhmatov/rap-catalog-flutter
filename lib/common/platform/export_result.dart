/// Чем закончился экспорт. Экран показывает сообщение на каждый вариант:
/// экспорт, который молчит, хуже упавшего.
sealed class ExportResult {
  const ExportResult();
}

/// Файл записан на диск, [path] — полный путь.
final class ExportSaved extends ExportResult {
  const ExportSaved(this.path);

  final String path;
}

/// Браузер скачал файл [fileName] в свои загрузки.
final class ExportDownloaded extends ExportResult {
  const ExportDownloaded(this.fileName);

  final String fileName;
}

/// Платформа не умеет сохранять файлы.
final class ExportUnsupported extends ExportResult {
  const ExportUnsupported();
}

final class ExportFailed extends ExportResult {
  const ExportFailed(this.error);

  final Object error;
}
