import 'package:flutter/material.dart';
import 'app_colors.dart';

/// Semantic color tokens for the Home screen hero header in Light and Dark modes.
/// Guarantees WCAG AA contrast (>= 4.5:1 for normal text, >= 3:1 for large text)
/// without scattering hardcoded `isDark ? ... : ...` checks across widgets.
@immutable
class HomeHeaderTheme extends ThemeExtension<HomeHeaderTheme> {
  final Color mainText;
  final Color secondaryText;
  final Color accent;
  final Color collapsedTitle;
  final Color collapsedSubtitle;
  final List<Color> scrimColors;

  const HomeHeaderTheme({
    required this.mainText,
    required this.secondaryText,
    required this.accent,
    required this.collapsedTitle,
    required this.collapsedSubtitle,
    required this.scrimColors,
  });

  static final HomeHeaderTheme light = HomeHeaderTheme(
    mainText: Colors.white,
    secondaryText: const Color(0xE6FFFFFF),
    accent: AppColors.lightGoldenAccent,
    collapsedTitle: AppColors.lightPrimaryDark,
    collapsedSubtitle: AppColors.lightSecondaryText,
    scrimColors: [
      Colors.black.withValues(alpha: 0.6),
      Colors.black.withValues(alpha: 0.2),
      Colors.white.withValues(alpha: 0.1),
    ],
  );

  static final HomeHeaderTheme dark = HomeHeaderTheme(
    mainText: AppColors.darkMainText,
    secondaryText: AppColors.darkSecondaryText,
    accent: AppColors.darkGoldenAccent,
    collapsedTitle: AppColors.darkMainText,
    collapsedSubtitle: AppColors.darkSecondaryText,
    scrimColors: [
      Colors.black.withValues(alpha: 0.65),
      Colors.black.withValues(alpha: 0.35),
      Colors.black.withValues(alpha: 0.82),
    ],
  );

  static HomeHeaderTheme of(BuildContext context) {
    final ext = Theme.of(context).extension<HomeHeaderTheme>();
    if (ext != null) return ext;
    return Theme.of(context).brightness == Brightness.dark ? dark : light;
  }

  @override
  HomeHeaderTheme copyWith({
    Color? mainText,
    Color? secondaryText,
    Color? accent,
    Color? collapsedTitle,
    Color? collapsedSubtitle,
    List<Color>? scrimColors,
  }) {
    return HomeHeaderTheme(
      mainText: mainText ?? this.mainText,
      secondaryText: secondaryText ?? this.secondaryText,
      accent: accent ?? this.accent,
      collapsedTitle: collapsedTitle ?? this.collapsedTitle,
      collapsedSubtitle: collapsedSubtitle ?? this.collapsedSubtitle,
      scrimColors: scrimColors ?? this.scrimColors,
    );
  }

  @override
  HomeHeaderTheme lerp(ThemeExtension<HomeHeaderTheme>? other, double t) {
    if (other is! HomeHeaderTheme) return this;
    return HomeHeaderTheme(
      mainText: Color.lerp(mainText, other.mainText, t)!,
      secondaryText: Color.lerp(secondaryText, other.secondaryText, t)!,
      accent: Color.lerp(accent, other.accent, t)!,
      collapsedTitle: Color.lerp(collapsedTitle, other.collapsedTitle, t)!,
      collapsedSubtitle: Color.lerp(collapsedSubtitle, other.collapsedSubtitle, t)!,
      scrimColors: [
        for (var i = 0; i < scrimColors.length && i < other.scrimColors.length; i++)
          Color.lerp(scrimColors[i], other.scrimColors[i], t)!,
      ],
    );
  }
}

class AppTheme {
  static ThemeData get lightTheme {
    return ThemeData(
      fontFamily: 'IBMPlexSansArabic',
      brightness: Brightness.light,
      primaryColor: AppColors.lightPrimary,
      scaffoldBackgroundColor: AppColors.lightBackground,
      extensions: [HomeHeaderTheme.light],
      colorScheme: const ColorScheme.light(
        primary: AppColors.lightPrimary,
        primaryContainer: AppColors.lightPrimaryDark,
        secondary: AppColors.lightGoldenAccent,
        secondaryContainer: AppColors.lightTerracottaAccent,
        surface: AppColors.lightSurface,
        error: AppColors.lightError,
        onPrimary: Colors.white,
        onSecondary: Colors.white,
        onSurface: AppColors.lightPrimaryDark,
        onSurfaceVariant: AppColors.lightPrimaryDark,
        onError: Colors.white,
      ),
      textTheme: const TextTheme(
        bodyLarge: TextStyle(color: AppColors.lightPrimaryDark),
        bodyMedium: TextStyle(color: AppColors.lightPrimaryDark),
        titleLarge: TextStyle(color: AppColors.lightPrimaryDark),
      ),
      dividerTheme: const DividerThemeData(
        color: AppColors.lightDivider,
      ),
      cardTheme: const CardThemeData(
        color: AppColors.lightSurface,
        elevation: 0,
      ),
      useMaterial3: true,
    );
  }

  static ThemeData get darkTheme {
    return ThemeData(
      fontFamily: 'IBMPlexSansArabic',
      brightness: Brightness.dark,
      primaryColor: AppColors.darkPrimary,
      scaffoldBackgroundColor: AppColors.darkBackground,
      extensions: [HomeHeaderTheme.dark],
      colorScheme: const ColorScheme.dark(
        primary: AppColors.darkPrimary,
        primaryContainer: AppColors.darkPrimaryDark,
        secondary: AppColors.darkGoldenAccent,
        secondaryContainer: AppColors.darkTerracottaAccent,
        surface: AppColors.darkSurface,
        surfaceContainerHighest: AppColors.darkElevatedSurface,
        error: AppColors.darkError,
        onPrimary: AppColors.darkBackground,
        onSecondary: AppColors.darkBackground,
        onSurface: AppColors.darkMainText,
        onError: Colors.white,
      ),
      textTheme: const TextTheme(
        bodyLarge: TextStyle(color: AppColors.darkMainText),
        bodyMedium: TextStyle(color: AppColors.darkSecondaryText),
        titleLarge: TextStyle(color: AppColors.darkMainText),
      ),
      dividerTheme: const DividerThemeData(
        color: AppColors.darkDivider,
      ),
      cardTheme: const CardThemeData(
        color: AppColors.darkSurface,
        elevation: 0,
      ),
      useMaterial3: true,
    );
  }
}
