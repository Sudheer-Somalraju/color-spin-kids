import 'dart:math' as math;
import 'package:material_ui/material_ui.dart';

/// Precomputed jewel-toned & holographic prismatic palette derived from a base glitter color.
class _GlitterTones {
  const _GlitterTones({
    required this.deepBase,
    required this.midBase,
    required this.brightBase,
    required this.prismWarm,
    required this.prismCool,
    required this.prismAccent,
  });

  final Color deepBase;
  final Color midBase;
  final Color brightBase;
  final Color prismWarm;
  final Color prismCool;
  final Color prismAccent;

  factory _GlitterTones.from(Color base) {
    final hsl = HSLColor.fromColor(base);
    final isNeutral = hsl.saturation < 0.16;

    // Rich deep jewel shadow gives dramatic contrast so sparkles blaze like real craft glitter.
    final deepSat = isNeutral ? 0.14 : math.max(hsl.saturation, 0.82).clamp(0.0, 1.0);
    final deepLight = (hsl.lightness * 0.50).clamp(0.10, 0.42);
    final deepBase = HSLColor.fromAHSL(1.0, hsl.hue, deepSat, deepLight).toColor();

    final midSat = isNeutral ? 0.16 : math.max(hsl.saturation, 0.88).clamp(0.0, 1.0);
    final midLight = hsl.lightness.clamp(0.28, 0.58);
    final midBase = HSLColor.fromAHSL(1.0, hsl.hue, midSat, midLight).toColor();

    final brightBase = HSLColor.fromAHSL(
      1.0,
      hsl.hue,
      isNeutral ? 0.10 : math.max(hsl.saturation, 0.90).clamp(0.0, 1.0),
      (hsl.lightness + 0.24).clamp(0.66, 0.88),
    ).toColor();

    // Iridescent holographic neighbor hues (+36 deg and -38 deg) like real prismatic glitter.
    final prismWarm = isNeutral
        ? const Color(0xFFFFD6F6)
        : HSLColor.fromAHSL(
            1.0,
            (hsl.hue + 36.0) % 360.0,
            0.96,
            0.66,
          ).toColor();

    final prismCool = isNeutral
        ? const Color(0xFFB5ECFF)
        : HSLColor.fromAHSL(
            1.0,
            (hsl.hue - 38.0 + 360.0) % 360.0,
            0.96,
            0.64,
          ).toColor();

    // Contrasting holographic catch-light (electric aqua/gold/magenta micro-flash).
    final prismAccent = isNeutral
        ? const Color(0xFFFFF0A6)
        : HSLColor.fromAHSL(
            1.0,
            (hsl.hue + 145.0) % 360.0,
            0.95,
            0.70,
          ).toColor();

    return _GlitterTones(
      deepBase: deepBase,
      midBase: midBase,
      brightBase: brightBase,
      prismWarm: prismWarm,
      prismCool: prismCool,
      prismAccent: prismAccent,
    );
  }
}

/// Deterministic high-intensity holographic glitter renderer for swatches,
/// filled regions, and freehand brush strokes.
class GlitterPainter {
  const GlitterPainter._();

  /// Paints a deep velvety metallic base + glowing bokeh circles + dense packed
  /// prismatic glitter dust + blazing starburst glints clipped inside [clipPath]
  /// in 1000x1000 canvas coordinates.
  static void paintGlitterRegion({
    required Canvas canvas,
    required Path clipPath,
    required Color baseColor,
    required double shimmerPhase, // 0.0 .. 1.0 animation cycle
    int seed = 1,
  }) {
    final bounds = clipPath.getBounds();
    if (bounds.isEmpty) return;

    final tones = _GlitterTones.from(baseColor);

    canvas.save();
    canvas.clipPath(clipPath);

    // 1. Rich jewel-toned base with sweeping iridescent sheen band
    final shift = math.sin(shimmerPhase * math.pi * 2) * 0.22;
    final baseGradient = LinearGradient(
      begin: Alignment(-1.1 + shift, -1.0),
      end: Alignment(1.1 + shift, 1.0),
      colors: [
        tones.deepBase,
        tones.midBase,
        tones.prismCool,
        tones.midBase,
        tones.deepBase,
      ],
      stops: const [0.0, 0.26, 0.50, 0.74, 1.0],
    );
    canvas.drawRect(
      bounds,
      Paint()..shader = baseGradient.createShader(bounds),
    );

    // Sweeping specular light ribbon across the glitter bed
    final ribbonPos = -0.8 + shimmerPhase * 2.6;
    final sheenGradient = LinearGradient(
      begin: Alignment(ribbonPos - 0.55, -1.0),
      end: Alignment(ribbonPos + 0.55, 1.0),
      colors: [
        Colors.transparent,
        tones.prismWarm.withValues(alpha: 0.24),
        Colors.white.withValues(alpha: 0.26),
        tones.prismCool.withValues(alpha: 0.22),
        Colors.transparent,
      ],
      stops: const [0.0, 0.28, 0.50, 0.72, 1.0],
    );
    canvas.drawRect(
      bounds,
      Paint()..shader = sheenGradient.createShader(bounds),
    );

    // 2. Luminous soft bokeh orbs (signature macro-glitter depth)
    final area = bounds.width * bounds.height;
    final bokehCell = area > 420000 ? 84.0 : 66.0;
    final bMinCol = (bounds.left / bokehCell).floor() - 1;
    final bMaxCol = (bounds.right / bokehCell).ceil() + 1;
    final bMinRow = (bounds.top / bokehCell).floor() - 1;
    final bMaxRow = (bounds.bottom / bokehCell).ceil() + 1;

    final bokehFill = Paint()..style = PaintingStyle.fill;
    final bokehRim = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.0;

    for (var r = bMinRow; r <= bMaxRow; r++) {
      for (var c = bMinCol; c <= bMaxCol; c++) {
        final hb1 = _hash(c, r, seed + 503);
        if ((hb1 % 3) == 0) continue; // natural organic clustering

        final hb2 = _hash(c + 41, r + 83, seed + 503);
        final hb3 = _hash(c + 19, r + 67, seed + 503);

        final bx = (c + (hb1 % 100) / 100.0) * bokehCell;
        final by = (r + (hb2 % 100) / 100.0) * bokehCell;
        final radius = 12.0 + (hb3 % 18); // 12..29 in 1000x1000 space

        final phaseOff = (hb2 % 100) / 100.0;
        final pulse = 0.55 +
            0.45 * math.sin((shimmerPhase + phaseOff) * math.pi * 2);

        final orbColor = switch (hb1 % 5) {
          0 => tones.brightBase,
          1 => tones.prismWarm,
          2 => tones.prismCool,
          3 => Colors.white,
          _ => tones.prismAccent,
        };

        // Soft outer luminous halo
        bokehFill.color = orbColor.withValues(alpha: (0.14 + pulse * 0.14).clamp(0.0, 1.0));
        canvas.drawCircle(Offset(bx, by), radius * 1.18, bokehFill);

        // Crisp glowing bokeh disc
        bokehFill.color = orbColor.withValues(alpha: (0.20 + pulse * 0.22).clamp(0.0, 1.0));
        canvas.drawCircle(Offset(bx, by), radius * 0.78, bokehFill);

        // Delicate luminous bokeh rim on larger spheres
        if (radius > 19) {
          bokehRim.color = Colors.white.withValues(alpha: (0.16 + pulse * 0.20).clamp(0.0, 1.0));
          canvas.drawCircle(Offset(bx, by), radius * 0.78, bokehRim);
        }
      }
    }

    // 3. Ultra-dense fine glitter dust & faceted micro-grains (3 grains per tight cell)
    final grainCell = area > 450000 ? 27.0 : 21.0;
    final minCol = (bounds.left / grainCell).floor();
    final maxCol = (bounds.right / grainCell).ceil();
    final minRow = (bounds.top / grainCell).floor();
    final maxRow = (bounds.bottom / grainCell).ceil();

    final flakePaint = Paint()..style = PaintingStyle.fill;

    for (var r = minRow; r <= maxRow; r++) {
      for (var c = minCol; c <= maxCol; c++) {
        final h1 = _hash(c, r, seed);
        final h2 = _hash(c + 37, r + 91, seed);
        final h3 = _hash(c + 73, r + 19, seed);

        final phaseOffset = (h3 % 100) / 100.0;
        final wave = 0.5 + 0.5 * math.sin((shimmerPhase + phaseOffset) * math.pi * 2);
        // Sharp specular flash curve so grains snap bright like real metallic foil
        final flash = wave * wave;

        // Grain A: Primary faceted micro-flake (diamond or crisp dot)
        final fx1 = (c + (h1 % 100) / 100.0) * grainCell;
        final fy1 = (r + (h2 % 100) / 100.0) * grainCell;
        final r1 = 2.0 + (h3 % 4) * 0.75;
        final kind1 = h1 % 7;
        final color1 = switch (kind1) {
          0 => Colors.white.withValues(alpha: (0.58 + flash * 0.42).clamp(0.0, 1.0)),
          1 => tones.brightBase.withValues(alpha: (0.62 + wave * 0.36).clamp(0.0, 1.0)),
          2 => tones.prismWarm.withValues(alpha: (0.58 + wave * 0.38).clamp(0.0, 1.0)),
          3 => tones.prismCool.withValues(alpha: (0.58 + wave * 0.38).clamp(0.0, 1.0)),
          4 => tones.prismAccent.withValues(alpha: (0.55 + flash * 0.42).clamp(0.0, 1.0)),
          5 => tones.deepBase.withValues(alpha: 0.62), // dark facet contrast!
          _ => const Color(0xFFFFF4C2).withValues(alpha: (0.55 + flash * 0.45).clamp(0.0, 1.0)),
        };
        flakePaint.color = color1;
        if ((h2 & 1) == 0) {
          _drawDiamondFacet(canvas, Offset(fx1, fy1), r1 * 1.15, flakePaint);
        } else {
          canvas.drawCircle(Offset(fx1, fy1), r1, flakePaint);
        }

        // Grain B: Secondary densely packed prismatic speck
        final fx2 = (c + ((h2 * 3 + 17) % 100) / 100.0) * grainCell;
        final fy2 = (r + ((h3 * 5 + 29) % 100) / 100.0) * grainCell;
        final r2 = 1.5 + (h1 % 3) * 0.65;
        final color2 = switch (h2 % 5) {
          0 => Colors.white.withValues(alpha: (0.50 + flash * 0.50).clamp(0.0, 1.0)),
          1 => tones.prismWarm.withValues(alpha: (0.52 + wave * 0.40).clamp(0.0, 1.0)),
          2 => tones.prismCool.withValues(alpha: (0.52 + wave * 0.40).clamp(0.0, 1.0)),
          3 => tones.brightBase.withValues(alpha: (0.58 + wave * 0.36).clamp(0.0, 1.0)),
          _ => tones.deepBase.withValues(alpha: 0.52),
        };
        flakePaint.color = color2;
        canvas.drawCircle(Offset(fx2, fy2), r2, flakePaint);

        // Grain C: Ultra-fine blazing pinhole sparkle
        final fx3 = (c + ((h3 * 7 + 53) % 100) / 100.0) * grainCell;
        final fy3 = (r + ((h1 * 11 + 41) % 100) / 100.0) * grainCell;
        flakePaint.color = (h3 % 3 == 0 ? tones.prismAccent : Colors.white)
            .withValues(alpha: (0.35 + flash * 0.65).clamp(0.0, 1.0));
        canvas.drawCircle(Offset(fx3, fy3), 1.3 + (h2 % 2) * 0.7, flakePaint);
      }
    }

    // 4. Blazing starburst glints with soft glow halos
    final starCell = area > 450000 ? 54.0 : 44.0;
    final sMinCol = (bounds.left / starCell).floor();
    final sMaxCol = (bounds.right / starCell).ceil();
    final sMinRow = (bounds.top / starCell).floor();
    final sMaxRow = (bounds.bottom / starCell).ceil();

    for (var r = sMinRow; r <= sMaxRow; r++) {
      for (var c = sMinCol; c <= sMaxCol; c++) {
        final hs1 = _hash(c, r, seed + 997);
        if ((hs1 % 3) != 0) continue;

        final hs2 = _hash(c + 23, r + 59, seed + 997);
        final sx = (c + (hs1 % 100) / 100.0) * starCell;
        final sy = (r + (hs2 % 100) / 100.0) * starCell;

        final phaseOff = ((hs1 + hs2) % 100) / 100.0;
        final wave = 0.5 + 0.5 * math.sin((shimmerPhase + phaseOff) * math.pi * 2);
        final flare = 0.35 + 0.65 * (wave * wave);

        final starRadius = (8.0 + (hs2 % 9)) * (0.68 + flare * 0.52);
        final haloColor = switch (hs2 % 4) {
          0 => Colors.white,
          1 => tones.prismWarm,
          2 => tones.prismCool,
          _ => const Color(0xFFFFF4C2),
        };

        // Soft glowing aura behind the starburst
        flakePaint.color = haloColor.withValues(alpha: (0.28 * flare).clamp(0.0, 1.0));
        canvas.drawCircle(Offset(sx, sy), starRadius * 0.92, flakePaint);
        flakePaint.color = Colors.white.withValues(alpha: (0.48 * flare).clamp(0.0, 1.0));
        canvas.drawCircle(Offset(sx, sy), starRadius * 0.36, flakePaint);

        // Razor-sharp 4-point primary star + subtle diagonal cross for 8-point sparkle
        _drawFourPointStar(
          canvas,
          Offset(sx, sy),
          starRadius,
          Colors.white.withValues(alpha: (0.62 + flare * 0.38).clamp(0.0, 1.0)),
        );
        if ((hs1 & 1) == 0) {
          _drawDiagonalStar(
            canvas,
            Offset(sx, sy),
            starRadius * 0.58,
            haloColor.withValues(alpha: (0.55 + flare * 0.35).clamp(0.0, 1.0)),
          );
        }
      }
    }

    canvas.restore();
  }

  /// Paints intense holographic glitter flecks, glowing bokeh, and starbursts
  /// right along a freehand brush stroke.
  static void paintGlitterAlongStroke({
    required Canvas canvas,
    required List<Offset> points,
    required Color baseColor,
    required double strokeWidth,
    required double shimmerPhase,
  }) {
    if (points.isEmpty) return;

    final tones = _GlitterTones.from(baseColor);
    final flakePaint = Paint()..style = PaintingStyle.fill;
    final halfW = strokeWidth * 0.44;
    final spacing = math.max(5.5, strokeWidth * 0.28);

    Offset? lastDrawn;
    var stepIndex = 0;
    for (var i = 0; i < points.length; i++) {
      final pt = points[i];
      if (lastDrawn != null && (pt - lastDrawn).distance < spacing) {
        continue;
      }
      lastDrawn = pt;
      stepIndex++;

      final h1 = _hash(pt.dx.round(), pt.dy.round(), stepIndex + 11);
      final h2 = _hash(pt.dy.round(), pt.dx.round(), stepIndex + 31);
      final h3 = _hash(pt.dx.round() + 17, pt.dy.round() + 23, stepIndex + 53);

      final wave = 0.5 +
          0.5 * math.sin((shimmerPhase + (h1 % 100) / 100.0) * math.pi * 2);
      final flash = wave * wave;

      // 1. Soft bokeh orb glowing inside the stroke
      if (stepIndex % 2 == 0) {
        final bx = pt.dx + (((h3 % 100) / 50.0) - 1.0) * (halfW * 0.65);
        final by = pt.dy + ((((h3 >> 3) % 100) / 50.0) - 1.0) * (halfW * 0.65);
        final bokehColor = switch (stepIndex % 3) {
          0 => tones.prismWarm,
          1 => tones.prismCool,
          _ => tones.brightBase,
        };
        flakePaint.color = bokehColor.withValues(alpha: (0.24 + wave * 0.22).clamp(0.0, 1.0));
        canvas.drawCircle(
          Offset(bx, by),
          (strokeWidth * 0.34).clamp(4.0, 14.0),
          flakePaint,
        );
      }

      // 2. Dense cluster of 4 holographic micro-grains per sample
      for (var g = 0; g < 4; g++) {
        final hg = _hash(h1 + g * 19, h2 + g * 43, stepIndex + g * 7);
        final ox = (((hg % 100) / 50.0) - 1.0) * halfW;
        final oy = ((((hg >> 4) % 100) / 50.0) - 1.0) * halfW;
        final pos = Offset(pt.dx + ox, pt.dy + oy);
        final dotR = (strokeWidth * (0.06 + (hg % 4) * 0.025)).clamp(1.3, 4.4);

        flakePaint.color = switch (hg % 6) {
          0 => Colors.white.withValues(alpha: (0.60 + flash * 0.40).clamp(0.0, 1.0)),
          1 => tones.brightBase.withValues(alpha: (0.62 + wave * 0.36).clamp(0.0, 1.0)),
          2 => tones.prismWarm.withValues(alpha: (0.60 + wave * 0.36).clamp(0.0, 1.0)),
          3 => tones.prismCool.withValues(alpha: (0.60 + wave * 0.36).clamp(0.0, 1.0)),
          4 => tones.prismAccent.withValues(alpha: (0.55 + flash * 0.42).clamp(0.0, 1.0)),
          _ => tones.deepBase.withValues(alpha: 0.58),
        };
        canvas.drawCircle(pos, dotR, flakePaint);
      }

      // 3. Blazing starburst glint with glow halo
      if (stepIndex % 2 == 1) {
        final sx = pt.dx + (((h1 % 100) / 50.0) - 1.0) * (halfW * 0.78);
        final sy = pt.dy + (((h2 % 100) / 50.0) - 1.0) * (halfW * 0.78);
        final starR = (strokeWidth * 0.28).clamp(5.0, 13.5) * (0.72 + flash * 0.45);
        flakePaint.color = Colors.white.withValues(alpha: (0.34 * (0.5 + flash * 0.5)).clamp(0.0, 1.0));
        canvas.drawCircle(Offset(sx, sy), starR * 0.72, flakePaint);
        _drawFourPointStar(
          canvas,
          Offset(sx, sy),
          starR,
          Colors.white.withValues(alpha: (0.68 + flash * 0.32).clamp(0.0, 1.0)),
        );
      }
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

  static void _drawDiamondFacet(
    Canvas canvas,
    Offset center,
    double radius,
    Paint paint,
  ) {
    final path = Path()
      ..moveTo(center.dx, center.dy - radius)
      ..lineTo(center.dx + radius * 0.82, center.dy)
      ..lineTo(center.dx, center.dy + radius)
      ..lineTo(center.dx - radius * 0.82, center.dy)
      ..close();
    canvas.drawPath(path, paint);
  }

  static void _drawFourPointStar(
    Canvas canvas,
    Offset center,
    double radius,
    Color color,
  ) {
    final inner = radius * 0.22;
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

  static void _drawDiagonalStar(
    Canvas canvas,
    Offset center,
    double radius,
    Color color,
  ) {
    final diag = radius * 0.7071;
    final inner = radius * 0.20;
    final path = Path()
      ..moveTo(center.dx - diag, center.dy - diag)
      ..lineTo(center.dx, center.dy - inner)
      ..lineTo(center.dx + diag, center.dy - diag)
      ..lineTo(center.dx + inner, center.dy)
      ..lineTo(center.dx + diag, center.dy + diag)
      ..lineTo(center.dx, center.dy + inner)
      ..lineTo(center.dx - diag, center.dy + diag)
      ..lineTo(center.dx - inner, center.dy)
      ..close();
    canvas.drawPath(path, Paint()..color = color);
  }

  static int _hash(int x, int y, int seed) {
    var h = x * 374761393 + y * 668265263 + seed * 1442695041;
    h = (h ^ (h >> 13)) * 1274126177;
    return (h ^ (h >> 16)) & 0x7FFFFFFF;
  }
}

/// Intense holographic bokeh & glitter overlay painter for circular paint swatches
/// in the palette dock and Spinner Color Mixer preview.
class GlitterSwatchOverlayPainter extends CustomPainter {
  const GlitterSwatchOverlayPainter({required this.baseColor});

  final Color baseColor;

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = math.min(size.width, size.height) / 2;
    final tones = _GlitterTones.from(baseColor);

    canvas.save();
    canvas.clipPath(
      Path()..addOval(Rect.fromCircle(center: center, radius: radius)),
    );

    // 1. Deep jewel-toned metallic gradient base
    final rect = Offset.zero & size;
    final jewelGrad = LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: [
        tones.deepBase,
        tones.midBase,
        tones.prismCool,
        tones.deepBase,
      ],
      stops: const [0.0, 0.34, 0.66, 1.0],
    );
    canvas.drawRect(rect, Paint()..shader = jewelGrad.createShader(rect));

    // 2. Glowing bokeh orbs inside the swatch
    final bokehPaint = Paint()..style = PaintingStyle.fill;
    final bokehSpots = <(double, double, double, Color)>[
      (0.24, 0.26, 0.22, tones.prismWarm.withValues(alpha: 0.42)),
      (0.76, 0.72, 0.24, tones.prismCool.withValues(alpha: 0.42)),
      (0.66, 0.28, 0.17, Colors.white.withValues(alpha: 0.38)),
      (0.32, 0.76, 0.18, tones.prismAccent.withValues(alpha: 0.36)),
      (0.50, 0.50, 0.19, tones.brightBase.withValues(alpha: 0.32)),
    ];
    for (final (nx, ny, nr, col) in bokehSpots) {
      bokehPaint.color = col;
      canvas.drawCircle(
        Offset(size.width * nx, size.height * ny),
        radius * nr * 2,
        bokehPaint,
      );
    }

    // 3. Densely packed fine glitter dust across the swatch
    final seed = baseColor.toARGB32() & 0xFFFF;
    final dotPaint = Paint()..style = PaintingStyle.fill;
    for (var i = 0; i < 26; i++) {
      final h1 = GlitterPainter._hash(i * 13, seed, 7);
      final h2 = GlitterPainter._hash(seed, i * 29, 17);
      final px = size.width * (0.10 + (h1 % 80) / 100.0);
      final py = size.height * (0.10 + (h2 % 80) / 100.0);
      final dotR = 1.0 + (h1 % 3) * 0.55;
      dotPaint.color = switch (i % 5) {
        0 => Colors.white.withValues(alpha: 0.95),
        1 => tones.brightBase.withValues(alpha: 0.90),
        2 => tones.prismWarm.withValues(alpha: 0.88),
        3 => tones.prismCool.withValues(alpha: 0.88),
        _ => tones.prismAccent.withValues(alpha: 0.90),
      };
      canvas.drawCircle(Offset(px, py), dotR, dotPaint);
    }

    // 4. Three glowing 4-point starbursts with soft white halos
    final stars = <(double, double, double)>[
      (0.72, 0.28, radius * 0.34),
      (0.28, 0.58, radius * 0.25),
      (0.56, 0.74, radius * 0.20),
    ];
    for (final (nx, ny, sr) in stars) {
      final pos = Offset(size.width * nx, size.height * ny);
      dotPaint.color = Colors.white.withValues(alpha: 0.38);
      canvas.drawCircle(pos, sr * 0.72, dotPaint);
      GlitterPainter.drawSparkleStar(
        canvas,
        pos,
        sr,
        Colors.white.withValues(alpha: 0.98),
      );
    }

    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant GlitterSwatchOverlayPainter oldDelegate) =>
      oldDelegate.baseColor != baseColor;
}
