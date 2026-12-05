import 'package:flutter/material.dart';

import '../../l10n/app_localizations.dart';
import '../layout/app_layout.dart';
import '../widgets/message_view.dart';

/// Корень раздела во вложенном Navigator. В узком окне — сам раздел, в широком —
/// подсказка в правой колонке: раздел там уже стоит слева, и второй экземпляр
/// со своим состоянием (поле поиска) под деталью не нужен.
class SectionHome extends StatelessWidget {
  const SectionHome({super.key, required this.section});

  final Widget section;

  @override
  Widget build(BuildContext context) {
    if (!AppLayout.isWide(context)) return section;
    return Center(
      child: MessageView(text: AppLocalizations.of(context).selectArtistHint),
    );
  }
}
