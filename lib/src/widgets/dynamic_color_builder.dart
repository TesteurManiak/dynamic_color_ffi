import 'package:dynamic_color_ffi/dynamic_color_ffi.dart';
import 'package:dynamic_color_ffi/src/core_palettes_to_color_scheme.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

typedef DynamicColorBuilderCallback = Widget Function(
  ColorScheme? lightDynamic,
  ColorScheme? darkDynamic,
);

class DynamicColorBuilder extends StatefulWidget {
  const new({required this.builder, super.key});

  /// Builds the child widget of this widget, providing a light and dark [ColorScheme].
  ///
  /// The [ColorScheme]s will be null if dynamic color is not supported on the
  /// platform, or if the OS has yet to respond.
  final DynamicColorBuilderCallback builder;

  @override
  State<DynamicColorBuilder> createState() => _DynamicColorBuilderState();
}

class _DynamicColorBuilderState extends State<DynamicColorBuilder> {
  final _dynamicColorFfiPlugin = DynamicColorFfi();

  ColorScheme? _light;
  ColorScheme? _dark;

  @override
  void initState() {
    super.initState();
    initPlatformState();
  }

  void initPlatformState() {
    try {
      final corePalette = _dynamicColorFfiPlugin.getCorePalette();
      if (corePalette == null) return;
      if (kDebugMode) debugPrint('dynamic_color: Core palette detected.');

      setState(() {
        _light = corePalette.toColorScheme();
        _dark = corePalette.toColorScheme(brightness: .dark);
      });
      return;
    } on PlatformException {
      if (kDebugMode) {
        debugPrint('dynamic_color: Failed to obtain core palette.');
      }
    }
    if (kDebugMode) {
      debugPrint('dynamic_color: Dynamic color not detected on this device.');
    }
  }

  @override
  Widget build(BuildContext context) {
    return widget.builder(_light, _dark);
  }
}
