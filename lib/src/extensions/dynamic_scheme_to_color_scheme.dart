import 'package:dynamic_color_ffi/src/extensions/variant_to_dynamic_scheme_variant.dart';
import 'package:material_color_utilities/material_color_utilities.dart';
import 'package:material_ui/material_ui.dart';

extension DynamicSchemeToColorScheme on DynamicScheme {
  ColorScheme toColorScheme() {
    final colorScheme = ColorScheme.fromSeed(
      seedColor: Color(sourceColorArgb),
      brightness: isDark ? .dark : .light,
      contrastLevel: contrastLevel,
      dynamicSchemeVariant: variant.toDynamicSchemeVariant(),
    );

    return colorScheme.copyWith(
      primary: Color(primary),
      onPrimary: Color(onPrimary),
      primaryContainer: Color(primaryContainer),
      onPrimaryContainer: Color(onPrimaryContainer),
      primaryFixed: Color(primaryFixed),
      primaryFixedDim: Color(primaryFixedDim),
      onPrimaryFixed: Color(onPrimaryFixed),
      onPrimaryFixedVariant: Color(onPrimaryFixedVariant),
      secondary: Color(secondary),
      onSecondary: Color(onSecondary),
      secondaryContainer: Color(secondaryContainer),
      onSecondaryContainer: Color(onSecondaryContainer),
      secondaryFixed: Color(secondaryFixed),
      secondaryFixedDim: Color(secondaryFixedDim),
      onSecondaryFixed: Color(onSecondaryFixed),
      onSecondaryFixedVariant: Color(onSecondaryFixedVariant),
      tertiary: Color(tertiary),
      onTertiary: Color(onTertiary),
      tertiaryContainer: Color(tertiaryContainer),
      onTertiaryContainer: Color(onTertiaryContainer),
      tertiaryFixed: Color(tertiaryFixed),
      tertiaryFixedDim: Color(tertiaryFixedDim),
      onTertiaryFixed: Color(onTertiaryFixed),
      onTertiaryFixedVariant: Color(onTertiaryFixedVariant),
      error: Color(error),
      onError: Color(onError),
      errorContainer: Color(errorContainer),
      onErrorContainer: Color(onErrorContainer),
      surface: Color(surface),
      onSurface: Color(onSurface),
      surfaceDim: Color(surfaceDim),
      surfaceBright: Color(surfaceBright),
      surfaceContainerLowest: Color(surfaceContainerLowest),
      surfaceContainerLow: Color(surfaceContainerLow),
      surfaceContainer: Color(surfaceContainer),
      surfaceContainerHigh: Color(surfaceContainerHigh),
      surfaceContainerHighest: Color(surfaceContainerHighest),
      onSurfaceVariant: Color(onSurfaceVariant),
      outline: Color(outline),
      outlineVariant: Color(outlineVariant),
      shadow: Color(shadow),
      scrim: Color(scrim),
      inverseSurface: Color(inverseSurface),
      onInverseSurface: Color(inverseOnSurface),
      inversePrimary: Color(inversePrimary),
      surfaceTint: Color(surfaceTint),
    );
  }
}
