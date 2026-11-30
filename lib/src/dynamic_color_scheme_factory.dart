import 'dart:developer';

import 'package:dynamic_color_ffi/src/extensions/dynamic_scheme_to_color_scheme.dart';
import 'package:dynamic_color_ffi/src/extensions/variant_to_dynamic_scheme_variant.dart';
import 'package:flutter/foundation.dart';
import 'package:material_color_utilities/material_color_utilities.dart';
import 'package:material_ui/material_ui.dart';

abstract class const DynamicSchemeFactory() {
  ColorScheme generate({
    required Brightness brightness,
    double contrastLevel = 0.0,
  });

  ColorScheme get light => generate(brightness: .light);
  ColorScheme get dark => generate(brightness: .dark);

  ColorScheme get lightMediumContrast =>
      generate(brightness: .light, contrastLevel: .5);
  ColorScheme get darkMediumContrast =>
      generate(brightness: .dark, contrastLevel: .5);

  ColorScheme get lightHighContrast =>
      generate(brightness: .light, contrastLevel: 1);
  ColorScheme get darkHighContrast =>
      generate(brightness: .dark, contrastLevel: 1);
}

class const ColorPaletteSchemeFactory({
  required final List<TonalPalette> tonalPalettes,
  final DynamicSchemeVariant variant = .tonalSpot,
}) extends DynamicSchemeFactory {
  @override
  ColorScheme generate({
    required Brightness brightness,
    double contrastLevel = 0.0,
  }) {
    final scheme = DynamicScheme(
      // This is only used with the `fidelity` variant.
      sourceColorHct: tonalPalettes.first.keyColor,
      variant: variant.toVariant(),
      isDark: brightness == .dark,
      contrastLevel: contrastLevel,
      primaryPalette: tonalPalettes[0],
      secondaryPalette: tonalPalettes[1],
      tertiaryPalette: tonalPalettes[2],
      neutralPalette: tonalPalettes[3],
      neutralVariantPalette: tonalPalettes[4],
      errorPalette: tonalPalettes.length >= 6 ? tonalPalettes[5] : null,
    );

    return scheme.toColorScheme();
  }
}

typedef _SchemeConstructor = DynamicScheme Function({
  required Hct sourceColorHct,
  required bool isDark,
  required double contrastLevel,
});

/// Generates [ColorScheme]s using an accent [color] applied to a [variant] used
/// for theming.
class const AccentColorSchemeFactory({
  required final Color color,
  final DynamicSchemeVariant variant = .tonalSpot,
}) extends DynamicSchemeFactory {
  /// We need this since [scheme_from_variant.dart](https://github.com/material-foundation/material-color-utilities/blob/main/dart/test/utils/scheme_from_variant.dart)
  /// from MCU is not public yet.
  static final _constructors = <DynamicSchemeVariant, _SchemeConstructor>{
    .monochrome: SchemeMonochrome.new,
    .neutral: SchemeNeutral.new,
    .tonalSpot: SchemeTonalSpot.new,
    .vibrant: SchemeVibrant.new,
    .expressive: SchemeExpressive.new,
    .content: SchemeContent.new,
    .fidelity: SchemeFidelity.new,
    .rainbow: SchemeRainbow.new,
    .fruitSalad: SchemeFruitSalad.new,
  };

  @override
  ColorScheme generate({
    required Brightness brightness,
    double contrastLevel = 0.0,
  }) {
    var constructor = _constructors[variant];
    assert(constructor != null, 'Unknown constructor for variant $variant.');

    if (constructor == null && kDebugMode) {
      log(
        'dynamic_color: Could not create a color scheme with color variant '
        '$variant. Defaulting to [DynamicSchemeVariant.tonalSpot]. Please '
        'update the package or open an issue.',
        name: 'dynamic_color_ffi',
      );
    }

    // In case a new variant is added which we haven't added the constructor
    // for, we default to [Variant.tonalSpot].
    constructor ??= SchemeTonalSpot.new;

    return constructor(
      contrastLevel: contrastLevel,
      isDark: brightness == .dark,
      sourceColorHct: .fromInt(color.toARGB32()),
    ).toColorScheme();
  }
}
