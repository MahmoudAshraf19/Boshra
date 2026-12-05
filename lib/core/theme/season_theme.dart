import 'package:flutter/material.dart';

import '../season/season_service.dart';

/// Colours of the seasonal look ("Night of the Journey": deep indigo, teal horizon, moon gold).
/// Cards of the season are always dark so they look the same in light and dark mode.
@immutable
class SeasonPalette extends ThemeExtension<SeasonPalette> {
  final Color ink; // deepest night
  final Color indigo;
  final Color teal; // horizon glow
  final Color gold; // moon gold
  final Color mist; // soft silver-blue text

  const SeasonPalette({
    required this.ink,
    required this.indigo,
    required this.teal,
    required this.gold,
    required this.mist,
  });

  static const rajab = SeasonPalette(
    ink: Color(0xFF080D26),
    indigo: Color(0xFF17266B),
    teal: Color(0xFF1F7A8C),
    gold: Color(0xFFF2D48A),
    mist: Color(0xFFC9D6F2),
  );

  /// Vertical night gradient used by every seasonal surface.
  List<Color> get night => [ink, indigo, Color.lerp(indigo, teal, 0.7)!];

  @override
  SeasonPalette copyWith({Color? ink, Color? indigo, Color? teal, Color? gold, Color? mist}) => SeasonPalette(
        ink: ink ?? this.ink,
        indigo: indigo ?? this.indigo,
        teal: teal ?? this.teal,
        gold: gold ?? this.gold,
        mist: mist ?? this.mist,
      );

  @override
  SeasonPalette lerp(ThemeExtension<SeasonPalette>? other, double t) {
    if (other is! SeasonPalette) return this;
    return SeasonPalette(
      ink: Color.lerp(ink, other.ink, t)!,
      indigo: Color.lerp(indigo, other.indigo, t)!,
      teal: Color.lerp(teal, other.teal, t)!,
      gold: Color.lerp(gold, other.gold, t)!,
      mist: Color.lerp(mist, other.mist, t)!,
    );
  }
}

extension SeasonPaletteX on BuildContext {
  /// Null when no occasion is active.
  SeasonPalette? get seasonPalette => Theme.of(this).extension<SeasonPalette>();
}

/// Dresses the normal theme for an occasion without replacing the app's identity:
/// the olive primary stays; only the background/surfaces lean towards night-blue and the accent turns moon-gold.
class SeasonTheme {
  SeasonTheme._();

  static ThemeData apply(ThemeData base, Occasion o) {
    if (o == Occasion.none) return base;
    const p = SeasonPalette.rajab;
    final dark = base.brightness == Brightness.dark;
    final cs = base.colorScheme;
    Color tint(Color c, double t) => Color.lerp(c, p.indigo, t)!;
    return base.copyWith(
      scaffoldBackgroundColor: tint(base.scaffoldBackgroundColor, dark ? 0.16 : 0.045),
      colorScheme: cs.copyWith(
        secondary: dark ? p.gold : const Color(0xFFB98A2E),
        surface: tint(cs.surface, dark ? 0.12 : 0.0),
        surfaceContainerLow: tint(cs.surfaceContainerLow, dark ? 0.14 : 0.04),
        surfaceContainerHighest: tint(cs.surfaceContainerHighest, dark ? 0.14 : 0.05),
      ),
      extensions: base.extensions.values.followedBy([p]),
    );
  }
}
