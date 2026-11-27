import 'dynamic_color_ffi_platform_interface.dart';

class DynamicColorFfi {
  String? getPlatformVersion() =>
      DynamicColorFfiPlatform.instance.getPlatformVersion();
}
