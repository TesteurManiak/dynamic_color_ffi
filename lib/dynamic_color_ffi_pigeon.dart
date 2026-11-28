import 'package:dynamic_color_ffi/dynamic_color_ffi_platform_interface.dart';
import 'package:dynamic_color_ffi/src/gen/messages.g.dart';
import 'package:flutter/foundation.dart';
import 'package:material_color_utilities/material_color_utilities.dart';

/// An implementation of [DynamicColorFfiPlatform] that uses Pigeon, for
/// non-web platforms.
class PigeonDynamicColorFfi extends DynamicColorFfiPlatform {
  /// Creates a new plugin implementation instance.
  PigeonDynamicColorFfi({
    @visibleForTesting DynamicColorFfiPluginApiForNativeInterop? api,
  }) : _hostApi = api ?? DynamicColorFfiPluginApiForNativeInterop.getInstance();

  final DynamicColorFfiPluginApiForNativeInterop? _hostApi;

  @override
  List<TonalPalette>? getTonalPalettes() {
    final colors = _hostApi?.getTonalPalettes()?.toList();
    if (colors == null) return null;

    assert(
      colors.length % TonalPalette.commonSize == 0,
      'Received a list of colors that can\'t be formatted into tonal palettes',
    );

    // We split the entire color list into their respective tonal palettes.
    final palettes = <TonalPalette>[];
    for (
      int offset = 0;
      offset + TonalPalette.commonSize <= colors.length;
      offset += TonalPalette.commonSize
    ) {
      palettes.add(
        TonalPalette.fromList(
          colors.sublist(offset, offset + TonalPalette.commonSize),
        ),
      );
    }

    return palettes;
  }

  @override
  bool isDynamicColorAvailable() =>
      _hostApi?.isDynamicColorAvailable() ?? false;
}
