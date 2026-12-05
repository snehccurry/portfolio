import 'package:flutter/material.dart';

/// Light, warm palette with the signature gold accent.
class AppColors {
  static const Color background = Color(0xFFFBFAF7);
  static const Color surface = Colors.white;
  static const Color surfaceMuted = Color(0xFFF2EFE9);
  static const Color ink = Color(0xFF15130F);
  static const Color inkSoft = Color(0xFF4A463F);
  static const Color inkMuted = Color(0xFF8A847A);
  static const Color line = Color(0xFFE6E1D8);

  static const Color primary = Color(0xFFD0A05F);
  static const Color primaryDeep = Color(0xFFA9783A);
  static const Color primarySoft = Color(0xFFF5E9D6);

  /// Parses "#RRGGBB" from the content file.
  static Color fromHex(String hex) {
    final h = hex.replaceAll('#', '');
    return Color(int.parse(h.length == 6 ? 'FF$h' : h, radix: 16));
  }
}
