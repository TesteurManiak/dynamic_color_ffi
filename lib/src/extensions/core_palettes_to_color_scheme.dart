import 'package:material_color_utilities/material_color_utilities.dart';
import 'package:material_color_utilities/palettes/core_palettes.dart';
import 'package:material_ui/material_ui.dart';

extension CorePalettesToColorScheme on CorePalettes {
  /// Create a [ColorScheme] from the given `palette` obtained from the Android
  /// OS.
  ColorScheme toColorScheme({Brightness brightness = .light}) {
    final sourceColorHct = Hct.fromInt(primary.get(40));
    final isDark = brightness == .dark;
    final scheme = DynamicScheme(
      sourceColorHct: sourceColorHct,
      variant: .tonalSpot,
      isDark: isDark,
      primaryPalette: primary,
      secondaryPalette: secondary,
      tertiaryPalette: tertiary,
      neutralPalette: neutral,
      neutralVariantPalette: neutralVariant,
    );

    final colorScheme = ColorScheme.fromSeed(
      seedColor: Color(scheme.primary),
      brightness: brightness,
    );

    return colorScheme.copyWith(
      primary: Color(scheme.primary),
      onPrimary: Color(scheme.onPrimary),
      primaryContainer: Color(scheme.primaryContainer),
      onPrimaryContainer: Color(scheme.onPrimaryContainer),
      secondary: Color(scheme.secondary),
      onSecondary: Color(scheme.onSecondary),
      secondaryContainer: Color(scheme.secondaryContainer),
      onSecondaryContainer: Color(scheme.onSecondaryContainer),
      tertiary: Color(scheme.tertiary),
      onTertiary: Color(scheme.onTertiary),
      tertiaryContainer: Color(scheme.tertiaryContainer),
      onTertiaryContainer: Color(scheme.onTertiaryContainer),
      error: Color(scheme.error),
      onError: Color(scheme.onError),
      errorContainer: Color(scheme.errorContainer),
      onErrorContainer: Color(scheme.onErrorContainer),
      outline: Color(scheme.outline),
      outlineVariant: Color(scheme.outlineVariant),
      surface: Color(scheme.surface),
      onSurface: Color(scheme.onSurface),
      surfaceContainerHighest: Color(scheme.surfaceVariant),
      onSurfaceVariant: Color(scheme.onSurfaceVariant),
      inverseSurface: Color(scheme.inverseSurface),
      onInverseSurface: Color(scheme.inverseOnSurface),
      inversePrimary: Color(scheme.inversePrimary),
      shadow: Color(scheme.shadow),
      surfaceTint: Color(scheme.primary),
      scrim: Color(scheme.scrim),
    );
  }
}
