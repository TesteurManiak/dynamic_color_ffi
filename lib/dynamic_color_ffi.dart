import 'package:material_color_utilities/material_color_utilities.dart';

import 'dynamic_color_ffi_platform_interface.dart';

export 'src/dynamic_color_scheme_factory.dart'
    show
        AccentColorSchemeFactory,
        ColorPaletteSchemeFactory,
        DynamicSchemeFactory;
export 'src/extensions/core_palettes_to_color_scheme.dart'
    show CorePalettesToColorScheme;
export 'src/widgets/dynamic_color_builder.dart' show DynamicColorBuilder;

class DynamicColorFfi {
  List<TonalPalette>? getTonalPalettes() =>
      DynamicColorFfiPlatform.instance.getTonalPalettes();

  bool isDynamicColorAvailable() =>
      DynamicColorFfiPlatform.instance.isDynamicColorAvailable();
}
