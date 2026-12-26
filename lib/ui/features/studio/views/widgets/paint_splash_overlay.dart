import 'dart:math' as math;
import 'package:material_ui/material_ui.dart';

import '../../../../../domain/utils/glitter_painter.dart';

/// Paints a lively, organic color splash burst with flying droplets and optional glitter stars.
class PaintSplashPainter extends CustomPainter {
  const PaintSplashPainter({
    required this.center,
    required this.color,
    required this.progress,
    this.maxRadius = 64.0,
    this.seed = 0,
    this.isGlitter = false,
  });

  final Offset center;
  final Color color;
  final double progress;
  final double maxRadius;
  final int seed;
  final bool isGlitter;

  @override
  void paint(Canvas canvas, Size size) {
    final t = progress.clamp(0.0, 1.0);
    final eased = Curves.easeOutCubic.transform(t);
    final alpha = t < 0.55 ? 1.0 : ((1.0 - t) / 0.45).clamp(0.0, 1.0);
    if (alpha <= 0.01) return;

    final isVeryLight = color.computeLuminance() > 0.88;
    final fillColor = color.withValues(alpha: alpha);
    final borderColor = const Color(0xFF232533).withValues(alpha: alpha * 0.45);

    // 1. Soft translucent splash halo in the center
    final coreRadius = maxRadius * (0.28 + eased * 0.42);
    canvas.drawCircle(
      center,
      coreRadius,
      Paint()..color = color.withValues(alpha: alpha * 0.28),
    );

    // 2. Crisp expanding splash ring
    final ringRadius = maxRadius * (0.22 + eased * 0.72);
    canvas.drawCircle(
      center,
      ringRadius,
      Paint()
        ..color = isVeryLight ? borderColor : color.withValues(alpha: alpha * 0.78)
        ..style = PaintingStyle.stroke
        ..strokeWidth = (5.0 * (1.0 - t * 0.65)).clamp(1.2, 5.0),
    );

    // 3. Flying paint droplets (+ twinkling 4-point glitter stars when isGlitter is true!)
    final dropPaint = Paint()..color = fillColor;
    final dropOutline = Paint()
      ..color = borderColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.4;
    final highlightPaint = Paint()
      ..color = Colors.white.withValues(alpha: alpha * 0.65);

    const dropCount = 10;
    final angleOffset = (seed % 7) * 0.37;

    for (var i = 0; i < dropCount; i++) {
      final isBig = i.isEven;
      final baseAngle = angleOffset + i * (2 * math.pi / dropCount);
      final jitter = ((i * 19 + seed * 13) % 11 - 5) * 0.03;
      final angle = baseAngle + jitter;

      final speedScale = isBig ? 1.05 : 0.78;
      final dist = maxRadius * (0.22 + eased * speedScale);
      final gravityY = t * t * (isBig ? 10.0 : 6.0);
      final pos = Offset(
        center.dx + math.cos(angle) * dist,
        center.dy + math.sin(angle) * dist + gravityY,
      );

      final dropRadius =
          (isBig ? 7.8 : 4.6) * (1.0 - t * 0.45) * (maxRadius / 64.0).clamp(0.75, 1.3);

      if (isGlitter && !isBig) {
        // Sparkling 4-point star bursts out for glitter paints!
        GlitterPainter.drawSparkleStar(
          canvas,
          pos,
          dropRadius * 2.1,
          Colors.white.withValues(alpha: alpha),
        );
        GlitterPainter.drawSparkleStar(
          canvas,
          pos,
          dropRadius * 1.35,
          Color.lerp(color, const Color(0xFFFFF3B0), 0.55)!.withValues(alpha: alpha),
        );
        continue;
      }

      canvas.save();
      canvas.translate(pos.dx, pos.dy);
      canvas.rotate(angle);

      final ovalRect = Rect.fromCenter(
        center: Offset.zero,
        width: dropRadius * (isBig ? 2.5 : 2.0),
        height: dropRadius * 1.65,
      );
      canvas.drawOval(ovalRect, dropPaint);
      if (isVeryLight) {
        canvas.drawOval(ovalRect, dropOutline);
      }
      if (isBig) {
        canvas.drawCircle(
          Offset(-dropRadius * 0.25, -dropRadius * 0.25),
          dropRadius * 0.32,
          highlightPaint,
        );
      }
      canvas.restore();
    }

    // Extra shimmering star ring around glitter bursts
    if (isGlitter) {
      for (var s = 0; s < 5; s++) {
        final a = angleOffset + s * (2 * math.pi / 5) + 0.3;
        final d = maxRadius * (0.35 + eased * 0.92);
        GlitterPainter.drawSparkleStar(
          canvas,
          Offset(center.dx + math.cos(a) * d, center.dy + math.sin(a) * d),
          (7.5 * (1.0 - t * 0.4)).clamp(2.5, 8.0),
          Colors.white.withValues(alpha: alpha * 0.95),
        );
      }
    }
  }

  @override
  bool shouldRepaint(covariant PaintSplashPainter oldDelegate) =>
      oldDelegate.progress != progress ||
      oldDelegate.color != color ||
      oldDelegate.center != center ||
      oldDelegate.isGlitter != isGlitter;
}

/// Launches a brief, non-blocking animated color splash burst at [globalCenter].
void showColorSplashOverlay(
  BuildContext context, {
  required Offset globalCenter,
  required Color color,
  double maxRadius = 62.0,
  bool isGlitter = false,
}) {
  final overlay = Overlay.maybeOf(context);
  if (overlay == null) return;

  late OverlayEntry entry;
  entry = OverlayEntry(
    builder: (overlayContext) => _ColorSplashOverlayWidget(
      globalCenter: globalCenter,
      color: color,
      maxRadius: maxRadius,
      isGlitter: isGlitter,
      onComplete: () {
        if (entry.mounted) {
          entry.remove();
        }
      },
    ),
  );
  overlay.insert(entry);
}

class _ColorSplashOverlayWidget extends StatefulWidget {
  const _ColorSplashOverlayWidget({
    required this.globalCenter,
    required this.color,
    required this.maxRadius,
    required this.isGlitter,
    required this.onComplete,
  });

  final Offset globalCenter;
  final Color color;
  final double maxRadius;
  final bool isGlitter;
  final VoidCallback onComplete;

  @override
  State<_ColorSplashOverlayWidget> createState() =>
      _ColorSplashOverlayWidgetState();
}

class _ColorSplashOverlayWidgetState extends State<_ColorSplashOverlayWidget>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final int _seed;

  @override
  void initState() {
    super.initState();
    _seed = DateTime.now().microsecondsSinceEpoch & 0xFF;
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 440),
    )
      ..addStatusListener((status) {
        if (status == AnimationStatus.completed) {
          widget.onComplete();
        }
      })
      ..forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final boxSize = widget.maxRadius * 2.8;
    return Positioned(
      left: widget.globalCenter.dx - boxSize / 2,
      top: widget.globalCenter.dy - boxSize / 2,
      width: boxSize,
      height: boxSize,
      child: IgnorePointer(
        child: AnimatedBuilder(
          animation: _controller,
          builder: (context, _) => CustomPaint(
            painter: PaintSplashPainter(
              center: Offset(boxSize / 2, boxSize / 2),
              color: widget.color,
              progress: _controller.value,
              maxRadius: widget.maxRadius,
              seed: _seed,
              isGlitter: widget.isGlitter,
            ),
          ),
        ),
      ),
    );
  }
}
