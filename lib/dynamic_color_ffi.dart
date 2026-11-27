import 'package:material_color_utilities/material_color_utilities.dart';
import 'package:material_color_utilities/palettes/core_palettes.dart';

import 'dynamic_color_ffi_platform_interface.dart';

export 'src/core_palettes_to_color_scheme.dart' show CorePalettesToColorScheme;
export 'src/widgets/dynamic_color_builder.dart' show DynamicColorBuilder;

class DynamicColorFfi {
  CorePalettes? getCorePalette() =>
      DynamicColorFfiPlatform.instance.getCorePalette();

  List<TonalPalette>? getTonalPalettes() =>
      DynamicColorFfiPlatform.instance.getTonalPalettes();

  bool isDynamicColorAvailable() =>
      DynamicColorFfiPlatform.instance.isDynamicColorAvailable();
}
