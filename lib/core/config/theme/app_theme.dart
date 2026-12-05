import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'app_colors.dart';

/// Typography helpers: Inter Tight for display, Inter for body,
/// Instrument Serif italics for the editorial accents.
class AppText {
  static TextStyle display(double size, {Color color = AppColors.ink, FontWeight weight = FontWeight.w800}) =>
      GoogleFonts.interTight(fontSize: size, fontWeight: weight, color: color, height: 1.02, letterSpacing: -size * 0.035);

  static TextStyle serif(double size, {Color color = AppColors.primary}) =>
      GoogleFonts.instrumentSerif(fontSize: size, fontStyle: FontStyle.italic, color: color, height: 1.05);

  static TextStyle body(double size, {Color color = AppColors.inkSoft, FontWeight weight = FontWeight.w400, double height = 1.6}) =>
      GoogleFonts.inter(fontSize: size, color: color, fontWeight: weight, height: height);

  static TextStyle label({Color color = AppColors.inkMuted, double size = 12}) =>
      GoogleFonts.jetBrainsMono(fontSize: size, color: color, letterSpacing: 1.4, fontWeight: FontWeight.w500);
}

final themeDataLight = ThemeData(
  useMaterial3: true,
  scaffoldBackgroundColor: AppColors.background,
  colorScheme: ColorScheme.fromSeed(seedColor: AppColors.primary, surface: AppColors.surface),
  textTheme: GoogleFonts.interTextTheme(),
  splashFactory: InkSparkle.splashFactory,
  pageTransitionsTheme: const PageTransitionsTheme(builders: {
    TargetPlatform.android: FadeUpwardsPageTransitionsBuilder(),
  }),
);
