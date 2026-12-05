import 'package:flutter/material.dart';

import 'app_layout.dart';

/// Две колонки: [master] фиксированной ширины слева, [detail] — остаток справа.
class TwoPane extends StatelessWidget {
  const TwoPane({super.key, required this.master, required this.detail});

  final Widget master;
  final Widget detail;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SizedBox(width: AppLayout.masterWidth, child: master),
        const VerticalDivider(width: 1),
        Expanded(child: detail),
      ],
    );
  }
}
