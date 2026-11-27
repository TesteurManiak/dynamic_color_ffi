import 'package:dynamic_color_ffi/dynamic_color_ffi_platform_interface.dart';
import 'package:dynamic_color_ffi/src/gen/messages.g.dart';
import 'package:flutter/foundation.dart';

/// An implementation of [DynamicColorFfiPlatform] that uses Pigeon, for
/// non-web platforms.
class PigeonDynamicColorFfi extends DynamicColorFfiPlatform {
  /// Creates a new plugin implementation instance.
  PigeonDynamicColorFfi({
    @visibleForTesting DynamicColorFfiPluginApiForNativeInterop? api,
  }) : _hostApi = api ?? DynamicColorFfiPluginApiForNativeInterop.getInstance();

  final DynamicColorFfiPluginApiForNativeInterop? _hostApi;

  @override
  String? getPlatformVersion() => _hostApi?.getPlatformVersion();
}
