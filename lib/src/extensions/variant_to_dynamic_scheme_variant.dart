import 'package:material_color_utilities/material_color_utilities.dart';
import 'package:material_ui/material_ui.dart';

extension VariantToDynamicSchemeVariant on Variant {
  DynamicSchemeVariant toDynamicSchemeVariant() => switch (this) {
    .monochrome => .monochrome,
    .neutral => .neutral,
    .tonalSpot => .tonalSpot,
    .fidelity => .fidelity,
    .vibrant => .vibrant,
    .expressive => .expressive,
    .content => .content,
    .rainbow => .rainbow,
    .fruitSalad => .fruitSalad,
  };
}

extension DynamicSchemeVariantToVariant on DynamicSchemeVariant {
  Variant toVariant() => switch (this) {
    .monochrome => .monochrome,
    .neutral => .neutral,
    .tonalSpot => .tonalSpot,
    .fidelity => .fidelity,
    .vibrant => .vibrant,
    .expressive => .expressive,
    .content => .content,
    .rainbow => .rainbow,
    .fruitSalad => .fruitSalad,
  };
}
