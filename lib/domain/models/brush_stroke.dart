import 'package:material_ui/material_ui.dart';

/// A freehand brush or eraser stroke recorded in normalized 1000x1000 space.
class BrushStroke {
  const BrushStroke({
    required this.points,
    required this.color,
    required this.strokeWidth,
    this.isEraser = false,
    this.isGlitter = false,
    this.clipRegionId,
  });

  final List<Offset> points;
  final Color color;
  final double strokeWidth;
  final bool isEraser;
  final bool isGlitter;

  /// Optional region ID to clip this stroke neatly inside the lines.
  final String? clipRegionId;

  BrushStroke copyWithPoint(Offset point) {
    return BrushStroke(
      points: [...points, point],
      color: color,
      strokeWidth: strokeWidth,
      isEraser: isEraser,
      isGlitter: isGlitter,
      clipRegionId: clipRegionId,
    );
  }
}
