import 'package:flutter/foundation.dart';

import 'dynamic_color_ffi_platform_interface.dart';
import 'src/messages.g.dart';

/// An implementation of [DynamicColorFfiPlatform] that uses Pigeon, for
/// non-web platforms.
class PigeonDynamicColorFfi extends DynamicColorFfiPlatform {
  /// Creates a new plugin implementation instance.
  PigeonDynamicColorFfi({@visibleForTesting DynamicColorFfiPluginApi? api})
    : _hostApi = api ?? DynamicColorFfiPluginApi();

  final DynamicColorFfiPluginApi _hostApi;

  @override
  Future<String?> getPlatformVersion() async {
    return _hostApi.getPlatformVersion();
  }
}
