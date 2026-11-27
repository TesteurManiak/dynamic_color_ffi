import 'package:material_color_utilities/palettes/core_palettes.dart';

import 'dynamic_color_ffi_platform_interface.dart';

export 'src/widgets/dynamic_color_builder.dart' show DynamicColorBuilder;

class DynamicColorFfi {
  CorePalettes? getCorePalette() =>
      DynamicColorFfiPlatform.instance.getCorePalette();
}
