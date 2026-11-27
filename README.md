# dynamic_color_ffi

A Flutter package to create Material color schemes based on a platform's implementation of dynamic color.

This is a re-implementation of the package [dynamic_color](https://pub.dev/packages/dynamic_color) using FFI for better performance and platform integration. For now it only supports Android, other platforms will return `null`.

## Generate Pigeon Files

```sh
dart run pigeon --input pigeon/messages.dart
```
