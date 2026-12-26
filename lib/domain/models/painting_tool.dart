import 'package:material_ui/material_ui.dart';

import 'brush_stroke.dart';

/// Painting tools available in the kids' studio.
enum PaintingTool {
  bucket,
  brush,
  eraser,
  pan,
}

/// Kid-friendly brush thickness presets (in normalized 1000x1000 canvas units).
enum BrushSize {
  small(16.0, 'Small'),
  medium(32.0, 'Medium'),
  large(54.0, 'Big');

  const BrushSize(this.canvasStrokeWidth, this.label);

  final double canvasStrokeWidth;
  final String label;
}

/// Snapshot of the canvas state for lossless multi-step undo/redo.
class CanvasSnapshot {
  const CanvasSnapshot({
    required this.regionColors,
    required this.glitterRegions,
    required this.strokes,
  });

  final Map<String, Color> regionColors;
  final Set<String> glitterRegions;
  final List<BrushStroke> strokes;
}
