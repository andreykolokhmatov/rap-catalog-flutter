import '../../../../common/platform/export_result.dart';
import '../../../../l10n/app_localizations.dart';

extension ExportResultX on ExportResult {
  String message(AppLocalizations l10n) => switch (this) {
    ExportSaved(:final path) => l10n.exportSaved(path),
    ExportDownloaded(:final fileName) => l10n.exportDownloaded(fileName),
    ExportUnsupported() => l10n.exportUnsupported,
    ExportFailed() => l10n.exportFailed,
  };
}
