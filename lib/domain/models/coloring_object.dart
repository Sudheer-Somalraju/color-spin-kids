import 'dart:ui';

/// Normalized coordinate size for every vector coloring object.
const double kColoringCanvasSize = 1000.0;

/// One tappable, closed region of a coloring object.
class ColoringRegion {
  const ColoringRegion({
    required this.id,
    required this.label,
    required this.path,
    this.defaultColor = const Color(0xFFFFFFFF),
    this.drawOutline = true,
  });

  final String id;
  final String label;
  final Path path;
  final Color defaultColor;
  final bool drawOutline;
}

/// Decorative stroke-only paths (smiles, sparkles, cone lines) drawn on top.
class ColoringDetailLine {
  const ColoringDetailLine({
    required this.path,
    this.strokeWidth = 7.5,
    this.color = const Color(0xFF232533),
    this.fill = false,
  });

  final Path path;
  final double strokeWidth;
  final Color color;
  final bool fill;
}

/// A complete coloring book illustration composed of vector regions & lines.
class ColoringObject {
  const ColoringObject({
    required this.id,
    required this.title,
    required this.category,
    required this.cardColor,
    required this.regions,
    required this.detailLines,
    this.previewPalette = const {},
  });

  final String id;
  final String title;
  final String category;
  final Color cardColor;

  /// Ordered back-to-front; hit testing checks in reverse order (topmost first).
  final List<ColoringRegion> regions;
  final List<ColoringDetailLine> detailLines;

  /// Soft sample colors used on the object picker preview card.
  final Map<String, Color> previewPalette;

  ColoringRegion? regionById(String id) {
    for (final region in regions) {
      if (region.id == id) return region;
    }
    return null;
  }

  /// Finds the topmost region containing [canvasPoint] (in 0..1000 coordinates).
  ColoringRegion? hitTest(Offset canvasPoint) {
    for (var i = regions.length - 1; i >= 0; i--) {
      if (regions[i].path.contains(canvasPoint)) {
        return regions[i];
      }
    }
    return null;
  }
}
