import 'dart:developer';

import 'package:dynamic_color_ffi/dynamic_color_ffi.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

typedef DynamicColorBuilderCallback = Widget Function(
  DynamicSchemeFactory? schemes,
);

class DynamicColorBuilder extends StatefulWidget {
  const new({required this.builder, this.themeVariant = .tonalSpot, super.key});

  /// Tweaks how the dynamic colors are rendered.
  ///
  /// Will not work strictly as intended using [DynamicSchemeVariant.fidelity]
  /// on Android. Since we do not have access to the source color coming from
  /// the wallpaper, we instead use the `primary` color as a replacement, colors
  /// may be different than from the spec.
  ///
  /// On Android, the user may have defined their own variant to tweak the
  /// colors on their device, this parameter is not exposed to app developers,
  /// meaning that the user may see different colors in your application than in
  /// native apps from the OS.
  final DynamicSchemeVariant themeVariant;

  /// Builds the child widget of this widget, providing a light and dark
  /// [ColorScheme].
  ///
  /// The [ColorScheme]s will be null if dynamic color is not supported on the
  /// platform, or if the OS has yet to respond.
  final DynamicColorBuilderCallback builder;

  @override
  State<DynamicColorBuilder> createState() => _DynamicColorBuilderState();
}

class _DynamicColorBuilderState extends State<DynamicColorBuilder> {
  final _dynamicColorFfiPlugin = DynamicColorFfi();

  DynamicSchemeFactory? _factory;

  @override
  void initState() {
    super.initState();
    initPlatformState();
  }

  void initPlatformState() {
    try {
      final tonalPalettes = _dynamicColorFfiPlugin.getTonalPalettes();
      if (tonalPalettes == null) return;
      if (kDebugMode) {
        log(
          'dynamic_color: Tonal palettes detected.',
          name: 'dynamic_color_ffi',
        );
      }

      setState(() {
        _factory = ColorPaletteSchemeFactory(
          tonalPalettes: tonalPalettes,
          variant: widget.themeVariant,
        );
      });
      return;
    } on PlatformException catch (e, s) {
      if (kDebugMode) {
        log(
          'dynamic_color: Failed to obtain core palette.',
          error: e,
          stackTrace: s,
          name: 'dynamic_color_ffi',
        );
      }
    }
    if (kDebugMode) {
      log(
        'dynamic_color: Dynamic color not detected on this device.',
        name: 'dynamic_color_ffi',
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return widget.builder(_factory);
  }
}
