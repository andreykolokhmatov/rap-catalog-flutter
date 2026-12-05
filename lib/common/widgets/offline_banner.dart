import 'package:flutter/material.dart';

import '../../l10n/app_localizations.dart';

/// Плашка над данными, которые пришли из хранилища, а не из сети.
class OfflineBanner extends StatelessWidget {
  const OfflineBanner({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: scheme.tertiaryContainer,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        spacing: 10,
        children: [
          Icon(Icons.cloud_off, size: 20, color: scheme.onTertiaryContainer),
          Expanded(
            child: Text(
              AppLocalizations.of(context).offlineBanner,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: scheme.onTertiaryContainer,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
