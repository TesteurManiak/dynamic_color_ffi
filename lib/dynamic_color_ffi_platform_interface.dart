import 'package:material_color_utilities/material_color_utilities.dart';
import 'package:plugin_platform_interface/plugin_platform_interface.dart';

import 'dynamic_color_ffi_pigeon.dart';

abstract class DynamicColorFfiPlatform extends PlatformInterface {
  /// Constructs a DynamicColorFfiPlatform.
  DynamicColorFfiPlatform() : super(token: _token);

  static final Object _token = Object();

  static DynamicColorFfiPlatform _instance = PigeonDynamicColorFfi();

  /// The instance of [DynamicColorFfiPlatform] to use.
  ///
  /// Defaults to [PigeonDynamicColorFfi].
  static DynamicColorFfiPlatform get instance => _instance;

  /// Platform-specific implementations should set this with their own
  /// platform-specific class that extends [DynamicColorFfiPlatform] when
  /// they register themselves.
  static set instance(DynamicColorFfiPlatform instance) {
    PlatformInterface.verifyToken(instance, _token);
    _instance = instance;
  }

  List<TonalPalette>? getTonalPalettes() => throw UnimplementedError();

  bool isDynamicColorAvailable() => throw UnimplementedError();
}
