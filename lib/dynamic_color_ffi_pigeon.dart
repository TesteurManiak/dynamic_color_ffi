import 'package:dynamic_color_ffi/dynamic_color_ffi_platform_interface.dart';
import 'package:dynamic_color_ffi/src/gen/messages.g.dart';
import 'package:flutter/foundation.dart';
import 'package:material_color_utilities/material_color_utilities.dart';
import 'package:material_color_utilities/palettes/core_palettes.dart';

/// An implementation of [DynamicColorFfiPlatform] that uses Pigeon, for
/// non-web platforms.
class PigeonDynamicColorFfi extends DynamicColorFfiPlatform {
  /// Creates a new plugin implementation instance.
  PigeonDynamicColorFfi({
    @visibleForTesting DynamicColorFfiPluginApiForNativeInterop? api,
  }) : _hostApi = api ?? DynamicColorFfiPluginApiForNativeInterop.getInstance();

  final DynamicColorFfiPluginApiForNativeInterop? _hostApi;

  @override
  CorePalettes? getCorePalette() {
    final colors = _hostApi?.getCorePalette()?.toList();
    if (colors == null) return null;
    return CorePalettes(
      TonalPalette.fromList(_getPartition(colors, 0, TonalPalette.commonSize)),
      TonalPalette.fromList(_getPartition(colors, 1, TonalPalette.commonSize)),
      TonalPalette.fromList(_getPartition(colors, 2, TonalPalette.commonSize)),
      TonalPalette.fromList(_getPartition(colors, 3, TonalPalette.commonSize)),
      TonalPalette.fromList(_getPartition(colors, 4, TonalPalette.commonSize)),
    );
  }

  /// Returns a partition from a list.
  ///
  /// For example, given a list with 2 partitions of size 3.
  /// range = [1, 2, 3, 4, 5, 6];
  ///
  /// ```dart
  /// final range = [1, 2, 3, 4, 5, 6];
  /// _getPartition(range, 0, 3); // [1, 2, 3]
  /// _getPartition(range, 1, 3); // [4, 5, 6]
  /// ```
  List<int> _getPartition(
    List<int> list,
    int partitionNumber,
    int partitionSize,
  ) {
    return list.sublist(
      partitionNumber * partitionSize,
      (partitionNumber + 1) * partitionSize,
    );
  }
}
