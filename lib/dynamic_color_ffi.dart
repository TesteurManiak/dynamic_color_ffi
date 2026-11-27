
import 'dynamic_color_ffi_platform_interface.dart';

class DynamicColorFfi {
  Future<String?> getPlatformVersion() {
    return DynamicColorFfiPlatform.instance.getPlatformVersion();
  }
}
