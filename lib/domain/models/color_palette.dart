import 'package:material_ui/material_ui.dart';

/// A themed collection of kid-friendly colors.
class ColorPalette {
  const ColorPalette({
    required this.id,
    required this.name,
    required this.icon,
    required this.accentColor,
    required this.colors,
    this.isGlitter = false,
  });

  final String id;
  final String name;
  final IconData icon;
  final Color accentColor;
  final List<Color> colors;
  final bool isGlitter;

  ColorPalette copyWith({List<Color>? colors, bool? isGlitter}) {
    return ColorPalette(
      id: id,
      name: name,
      icon: icon,
      accentColor: accentColor,
      colors: colors ?? this.colors,
      isGlitter: isGlitter ?? this.isGlitter,
    );
  }
}
