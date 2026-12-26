import 'dart:math' as math;
import 'package:material_ui/material_ui.dart';

/// Deterministic shimmering glitter renderer for swatches, filled regions, and brush strokes.
class GlitterPainter {
  const GlitterPainter._();

  /// Paints a rich metallic base + multi-tone glitter flakes + twinkling 4-point stars
  /// clipped inside [clipPath] in 1000x1000 canvas coordinates.
  static void paintGlitterRegion({
    required Canvas canvas,
    required Path clipPath,
    required Color baseColor,
    required double shimmerPhase, // 0.0 .. 1.0 animation cycle
    int seed = 1,
  }) {
    final bounds = clipPath.getBounds();
    if (bounds.isEmpty) return;

    canvas.save();
    canvas.clipPath(clipPath);

    // 1. Glossy metallic base gradient with subtle sweeping sheen
    final lightTone = Color.lerp(baseColor, Colors.white, 0.36)!;
    final darkTone = Color.lerp(baseColor, const Color(0xFF1A1828), 0.20)!;
    final shift = math.sin(shimmerPhase * math.pi * 2) * 0.14;
    final gradient = LinearGradient(
      begin: Alignment(-1.0 + shift, -1.0),
      end: Alignment(1.0 + shift, 1.0),
      colors: [lightTone, baseColor, darkTone, lightTone],
      stops: const [0.0, 0.35, 0.72, 1.0],
    );
    canvas.drawRect(
      bounds,
      Paint()..shader = gradient.createShader(bounds),
    );

    // 2. Deterministic dense glitter micro-flakes across a 56x56 logical grid
    final highlightColor = Color.lerp(baseColor, Colors.white, 0.82)!;
    final glintWhite = Colors.white;
    final deepSparkle = Color.lerp(baseColor, const Color(0xFF1A1828), 0.32)!;

    const cell = 44.0;
    final minCol = (bounds.left / cell).floor();
    final maxCol = (bounds.right / cell).ceil();
    final minRow = (bounds.top / cell).floor();
    final maxRow = (bounds.bottom / cell).ceil();

    final flakePaint = Paint()..style = PaintingStyle.fill;

    for (var r = minRow; r <= maxRow; r++) {
      for (var c = minCol; c <= maxCol; c++) {
        // Fast deterministic hash per cell
        final h1 = _hash(c, r, seed);
        final h2 = _hash(c + 37, r + 91, seed);
        final h3 = _hash(c + 73, r + 19, seed);

        final fx = (c + (h1 % 100) / 100.0) * cell;
        final fy = (r + (h2 % 100) / 100.0) * cell;

        // Subtle twinkle modulation per flake
        final phaseOffset = (h3 % 100) / 100.0;
        final twinkle = 0.55 +
            0.45 * math.sin((shimmerPhase + phaseOffset) * math.pi * 2);

        // Micro dot 1 (bright sparkle)
        final isStar = (h1 % 9) == 0;
        if (isStar) {
          final starSize = (7.5 + (h2 % 6)) * (0.72 + twinkle * 0.45);
          _drawFourPointStar(
            canvas,
            Offset(fx, fy),
            starSize,
            glintWhite.withValues(alpha: (0.65 + twinkle * 0.35).clamp(0.0, 1.0)),
          );
        } else {
          final rDot = 2.4 + (h3 % 4) * 0.85;
          final kind = h1 % 5;
          flakePaint.color = switch (kind) {
            0 => glintWhite.withValues(alpha: (0.55 + twinkle * 0.45).clamp(0.0, 1.0)),
            1 || 2 => highlightColor.withValues(alpha: (0.5 + twinkle * 0.4).clamp(0.0, 1.0)),
            3 => deepSparkle.withValues(alpha: 0.42),
            _ => const Color(0xFFFFF8D6).withValues(alpha: (0.45 + twinkle * 0.45).clamp(0.0, 1.0)),
          };
          canvas.drawCircle(Offset(fx, fy), rDot, flakePaint);
        }

        // Second tiny micro-speck offset inside the same cell for rich density
        final fx2 = (c + ((h2 * 3 + 17) % 100) / 100.0) * cell;
        final fy2 = (r + ((h3 * 5 + 29) % 100) / 100.0) * cell;
        flakePaint.color = (h2.isEven ? glintWhite : highlightColor)
            .withValues(alpha: (0.35 + twinkle * 0.45).clamp(0.0, 1.0));
        canvas.drawCircle(Offset(fx2, fy2), 1.9 + (h1 % 3) * 0.6, flakePaint);
      }
    }

    canvas.restore();
  }

  /// Paints sparkling glitter flecks and stars right along a freehand brush stroke.
  static void paintGlitterAlongStroke({
    required Canvas canvas,
    required List<Offset> points,
    required Color baseColor,
    required double strokeWidth,
    required double shimmerPhase,
  }) {
    if (points.isEmpty) return;

    final highlight = Color.lerp(baseColor, Colors.white, 0.80)!;
    final flakePaint = Paint()..style = PaintingStyle.fill;
    final halfW = strokeWidth * 0.38;

    // Sample points spaced nicely so sparkles don't clump
    Offset? lastDrawn;
    for (var i = 0; i < points.length; i++) {
      final pt = points[i];
      if (lastDrawn != null && (pt - lastDrawn).distance < strokeWidth * 0.55) {
        continue;
      }
      lastDrawn = pt;

      final h1 = _hash(pt.dx.round(), pt.dy.round(), i + 11);
      final h2 = _hash(pt.dy.round(), pt.dx.round(), i + 31);
      final twinkle = 0.55 +
          0.45 * math.sin((shimmerPhase + (h1 % 100) / 100.0) * math.pi * 2);

      final ox = (((h1 % 100) / 50.0) - 1.0) * halfW;
      final oy = (((h2 % 100) / 50.0) - 1.0) * halfW;
      final pos = Offset(pt.dx + ox, pt.dy + oy);

      if (i % 3 == 0) {
        _drawFourPointStar(
          canvas,
          pos,
          (strokeWidth * 0.24).clamp(4.0, 11.0) * (0.75 + twinkle * 0.35),
          Colors.white.withValues(alpha: (0.65 + twinkle * 0.35).clamp(0.0, 1.0)),
        );
      } else {
        flakePaint.color = (i.isEven ? Colors.white : highlight)
            .withValues(alpha: (0.55 + twinkle * 0.45).clamp(0.0, 1.0));
        canvas.drawCircle(
          pos,
          (strokeWidth * 0.11).clamp(1.8, 4.5),
          flakePaint,
        );
      }

      // Secondary opposing speck
      final pos2 = Offset(pt.dx - ox * 0.7, pt.dy - oy * 0.7);
      flakePaint.color = highlight.withValues(alpha: 0.75);
      canvas.drawCircle(pos2, (strokeWidth * 0.08).clamp(1.5, 3.4), flakePaint);
    }
  }

  /// Draws a crisp 4-point star sparkle (`✦`) centered at [center].
  static void drawSparkleStar(
    Canvas canvas,
    Offset center,
    double radius,
    Color color,
  ) {
    _drawFourPointStar(canvas, center, radius, color);
  }

  static void _drawFourPointStar(
    Canvas canvas,
    Offset center,
    double radius,
    Color color,
  ) {
    final inner = radius * 0.28;
    final path = Path()
      ..moveTo(center.dx, center.dy - radius)
      ..lineTo(center.dx + inner, center.dy - inner)
      ..lineTo(center.dx + radius, center.dy)
      ..lineTo(center.dx + inner, center.dy + inner)
      ..lineTo(center.dx, center.dy + radius)
      ..lineTo(center.dx - inner, center.dy + inner)
      ..lineTo(center.dx - radius, center.dy)
      ..lineTo(center.dx - inner, center.dy - inner)
      ..close();
    canvas.drawPath(path, Paint()..color = color);
  }

  static int _hash(int x, int y, int seed) {
    var h = x * 374761393 + y * 668265263 + seed * 1442695041;
    h = (h ^ (h >> 13)) * 1274126177;
    return (h ^ (h >> 16)) & 0x7FFFFFFF;
  }
}

/// Decorative glitter overlay painter for circular paint swatches in the palette dock.
class GlitterSwatchOverlayPainter extends CustomPainter {
  const GlitterSwatchOverlayPainter({required this.baseColor});

  final Color baseColor;

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = math.min(size.width, size.height) / 2;

    canvas.save();
    canvas.clipPath(
      Path()..addOval(Rect.fromCircle(center: center, radius: radius)),
    );

    // Diagonal metallic shimmer sheen
    final sheen = LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: [
        Colors.white.withValues(alpha: 0.45),
        Colors.transparent,
        Colors.white.withValues(alpha: 0.28),
        Colors.black.withValues(alpha: 0.14),
      ],
      stops: const [0.0, 0.42, 0.65, 1.0],
    );
    canvas.drawRect(
      Offset.zero & size,
      Paint()..shader = sheen.createShader(Offset.zero & size),
    );

    // Crisp sparkle dots & two tiny 4-point glitter stars
    final dotPaint = Paint()..color = Colors.white.withValues(alpha: 0.88);
    canvas.drawCircle(Offset(size.width * 0.25, size.height * 0.30), 2.1, dotPaint);
    canvas.drawCircle(Offset(size.width * 0.72, size.height * 0.74), 2.0, dotPaint);
    canvas.drawCircle(Offset(size.width * 0.28, size.height * 0.72), 1.6, dotPaint);
    canvas.drawCircle(Offset(size.width * 0.65, size.height * 0.26), 1.5, dotPaint);

    GlitterPainter.drawSparkleStar(
      canvas,
      Offset(size.width * 0.73, size.height * 0.31),
      5.5,
      Colors.white.withValues(alpha: 0.95),
    );
    GlitterPainter.drawSparkleStar(
      canvas,
      Offset(size.width * 0.30, size.height * 0.56),
      3.8,
      Colors.white.withValues(alpha: 0.82),
    );

    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant GlitterSwatchOverlayPainter oldDelegate) =>
      oldDelegate.baseColor != baseColor;
}
