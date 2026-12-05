import 'package:flutter/widgets.dart';

/// Раскладка решается по ширине окна, а не по платформе: окно браузера бывает
/// узким, планшет — широким.
abstract final class AppLayout {
  /// С этой ширины список и деталь стоят рядом.
  static const twoPaneMinWidth = 840.0;

  /// Ширина левой колонки в двухколоночной раскладке.
  static const masterWidth = 400.0;

  static bool isWide(BuildContext context) =>
      MediaQuery.sizeOf(context).width >= twoPaneMinWidth;
}
