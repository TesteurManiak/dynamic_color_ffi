import 'package:pigeon/pigeon.dart';

// This file is where you define the interface between Dart code and host
// platform code. After editing this file, run
//   dart run pigeon --input pigeon/messages.dart
// to re-generate all of the output files.
//
// If you add new platforms to your plugin, add the corresponding output
// options in the PigeonOptions below.
//
// To learn more about Pigeon, see https://pub.dev/packages/pigeon.

@ConfigurePigeon(
  PigeonOptions(
    dartPackageName: 'dynamic_color_ffi',
    dartOut: 'lib/src/gen/messages.g.dart',
    kotlinOut:
        'android/src/main/kotlin/com/maniak/dynamic_color_ffi/Messages.g.kt',
    kotlinOptions: KotlinOptions(
      package: 'com.maniak.dynamic_color_ffi',
      useJni: true,
      appDirectory: 'example/',
    ),
  ),
)
@HostApi()
abstract class DynamicColorFfiPluginApi {
  /// Returns the current color scheme as a list of integers.
  Int32List? getCorePalette();

  Int32List? getTonalPalettes();

  bool isDynamicColorAvailable();
}
