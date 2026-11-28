# dynamic_color_ffi

A Flutter package to create Material color schemes based on a platform's implementation of dynamic color.

This is a re-implementation of the package [dynamic_color](https://pub.dev/packages/dynamic_color) using FFI for better performance and platform integration and which migrates to non-deprecated [material_color_utilities](https://pub.dev/packages/material_color_utilities) APIs (based of this [PR](https://github.com/material-foundation/flutter-packages/pull/699/changes#diff-d407b9aee3efbe6cd7e779f6f1220b290bcf111f948f00587da9798bdc2321de)).

⚠️ **For now it only supports Android**

## Usage

### With `DynamicColorBuilder`

```dart
DynamicColorBuilder(
  builder: (DynamicSchemeFactory? schemes) {
    return ...;
  }
);
```

### With `DynamicColorFfi`

```dart
final palettes = DynamicColorFfi().getTonalPalettes();
if (palettes != null) {
  final scheme = ColorPaletteSchemeFactory(tonalPalettes: tonalPalettes);
}
```

### Check if dynamic colors are supported

```dart
final isSupported = DynamicColorFfi().isDynamicColorAvailable();
```

## Generate Pigeon Files

```sh
dart run pigeon --input pigeon/messages.dart
```
