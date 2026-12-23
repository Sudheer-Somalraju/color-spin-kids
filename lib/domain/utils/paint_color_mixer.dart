import 'dart:math' as math;
import 'package:material_ui/material_ui.dart';

/// Paint-inspired RYB color mixing and spinner wheel utilities for kids.
///
/// Uses Gossett & Chen's RYB-to-RGB cubic interpolation so that kid-intuitive
/// paint mixtures work like real crayons/paints:
/// - Yellow + Blue -> Green
/// - Red + Yellow -> Orange
/// - Red + Blue -> Purple
class PaintColorMixer {
  const PaintColorMixer._();

  /// Converts a spinner wheel angle (in radians) and brightness value (-1..1)
  /// into a vivid color.
  ///
  /// The pointer sits at the top (12 o'clock = -pi/2). Rotating the wheel
  /// clockwise brings counter-clockwise colors under the pointer.
  static Color colorFromSpinner({
    required double wheelAngleRadians,
    required double shade, // -1.0 (dark) .. 0.0 (vivid) .. +1.0 (light/pastel)
  }) {
    final degrees = ((-wheelAngleRadians * 180.0 / math.pi) % 360.0 + 360.0) % 360.0;
    final baseColor = _rybHueToColor(degrees);
    return applyShade(baseColor, shade);
  }

  /// Applies kid-friendly shade adjustment (-1 = darker, 0 = bright, +1 = pastel).
  static Color applyShade(Color base, double shade) {
    final clamped = shade.clamp(-1.0, 1.0);
    if (clamped > 0) {
      // Blend toward bright warm white for soft pastels
      return Color.lerp(base, const Color(0xFFFFFFFF), clamped * 0.72)!;
    } else if (clamped < 0) {
      // Blend toward rich charcoal-navy so dark colors look deep, not muddy
      return Color.lerp(base, const Color(0xFF1A1828), (-clamped) * 0.68)!;
    }
    return base;
  }

  /// Computes a kid-friendly RYB wheel color at [degrees] in [0, 360).
  ///
  /// Places Red at 0°, Orange at 60°, Yellow at 120°, Green at 180°,
  /// Blue at 240°, Purple/Magenta at 300° — matching the artistic color wheel
  /// kids learn in school!
  static Color _rybHueToColor(double degrees) {
    const stops = <Color>[
      Color(0xFFFF3B30), // 0°   Red
      Color(0xFFFF8C00), // 60°  Orange
      Color(0xFFFFE119), // 120° Yellow
      Color(0xFF2ECC40), // 180° Green
      Color(0xFF00A8E8), // 225° Sky/Cyan-Blue
      Color(0xFF2962FF), // 260° Blue
      Color(0xFF8E24AA), // 305° Purple
      Color(0xFFFF2D95), // 335° Pink/Magenta
      Color(0xFFFF3B30), // 360° Red
    ];
    const angles = <double>[0, 60, 120, 180, 225, 260, 305, 335, 360];

    final d = (degrees % 360.0 + 360.0) % 360.0;
    for (var i = 0; i < angles.length - 1; i++) {
      if (d >= angles[i] && d <= angles[i + 1]) {
        final t = (d - angles[i]) / (angles[i + 1] - angles[i]);
        return Color.lerp(stops[i], stops[i + 1], t)!;
      }
    }
    return stops.first;
  }

  /// Stops for rendering the matching RYB artist wheel gradient cleanly.
  static List<Color> get wheelColors => const [
        Color(0xFFFF3B30),
        Color(0xFFFF8C00),
        Color(0xFFFFE119),
        Color(0xFF2ECC40),
        Color(0xFF00A8E8),
        Color(0xFF2962FF),
        Color(0xFF8E24AA),
        Color(0xFFFF2D95),
        Color(0xFFFF3B30),
      ];

  static List<double> get wheelStops => const [
        0.0,
        60 / 360,
        120 / 360,
        180 / 360,
        225 / 360,
        260 / 360,
        305 / 360,
        335 / 360,
        1.0,
      ];

  /// Mixes two paint colors using RYB subtractive paint space.
  ///
  /// [ratio] = 0.0 returns [colorA], 1.0 returns [colorB], 0.5 is an equal mix.
  static Color mixPaint(Color colorA, Color colorB, {double ratio = 0.5}) {
    final t = ratio.clamp(0.0, 1.0);
    final rybA = _rgbToRyb(colorA.r, colorA.g, colorA.b);
    final rybB = _rgbToRyb(colorB.r, colorB.g, colorB.b);

    final r = rybA.$1 + (rybB.$1 - rybA.$1) * t;
    final y = rybA.$2 + (rybB.$2 - rybA.$2) * t;
    final b = rybA.$3 + (rybB.$3 - rybA.$3) * t;
    final w = rybA.$4 + (rybB.$4 - rybA.$4) * t;

    final rgb = _rybToRgb(r, y, b, w);
    return Color.from(
      alpha: 1.0,
      red: rgb.$1.clamp(0.0, 1.0),
      green: rgb.$2.clamp(0.0, 1.0),
      blue: rgb.$3.clamp(0.0, 1.0),
    );
  }

  /// Converts RGB (0..1) into (R, Y, B, White) paint pigment amounts.
  static (double, double, double, double) _rgbToRyb(
    double r,
    double g,
    double b,
  ) {
    final white = math.min(r, math.min(g, b));
    var r1 = r - white;
    var g1 = g - white;
    var b1 = b - white;

    final maxG = math.max(r1, math.max(g1, b1));

    var y = math.min(r1, g1);
    r1 -= y;
    g1 -= y;

    if (b1 > 0 && g1 > 0) {
      b1 /= 2.0;
      g1 /= 2.0;
    }

    y += g1;
    b1 += g1;

    final maxY = math.max(r1, math.max(y, b1));
    if (maxY > 0) {
      final n = maxG / maxY;
      r1 *= n;
      y *= n;
      b1 *= n;
    }

    return (r1, y, b1, white);
  }

  /// Converts (R, Y, B, White) paint pigment back into RGB (0..1).
  static (double, double, double) _rybToRgb(
    double r,
    double y,
    double b,
    double white,
  ) {
    var r1 = r;
    var y1 = y;
    var b1 = b;

    final maxY = math.max(r1, math.max(y1, b1));

    final g1 = math.min(y1, b1);
    y1 -= g1;
    b1 -= g1;

    if (b1 > 0 && g1 > 0) {
      b1 *= 2.0;
      // Preserve lively greens when yellow + blue mix
    }

    r1 += y1;
    var g = g1 + y1;
    if (b1 > 0 && g1 > 0) {
      g = (g1 * 2.0) + y1;
    }

    final maxG = math.max(r1, math.max(g, b1));
    if (maxG > 0) {
      final n = maxY / maxG;
      r1 *= n;
      g *= n;
      b1 *= n;
    }

    return (r1 + white, g + white, b1 + white);
  }

  /// Returns a cheerful, kid-friendly name for any color.
  static String friendlyName(Color color) {
    final hsl = HSLColor.fromColor(color);
    if (hsl.lightness > 0.93) return 'Cloud White';
    if (hsl.lightness < 0.14) return 'Midnight Black';
    if (hsl.saturation < 0.14) {
      if (hsl.lightness > 0.65) return 'Silver Mist';
      return 'Pebble Grey';
    }

    final h = hsl.hue;
    final lightPrefix = hsl.lightness > 0.72
        ? 'Soft '
        : (hsl.lightness < 0.34 ? 'Deep ' : '');

    String base;
    if (h < 16 || h >= 345) {
      base = hsl.lightness > 0.70 ? 'Pink' : 'Red';
    } else if (h < 40) {
      base = hsl.lightness < 0.38 ? 'Brown' : 'Orange';
    } else if (h < 68) {
      base = 'Yellow';
    } else if (h < 95) {
      base = 'Lime';
    } else if (h < 158) {
      base = 'Green';
    } else if (h < 192) {
      base = 'Aqua';
    } else if (h < 248) {
      base = 'Blue';
    } else if (h < 288) {
      base = 'Purple';
    } else if (h < 322) {
      base = 'Magenta';
    } else {
      base = 'Bubblegum Pink';
    }

    if (lightPrefix.isEmpty) {
      return switch (base) {
        'Red' => 'Cherry Red',
        'Orange' => 'Tangerine',
        'Yellow' => 'Sunny Yellow',
        'Lime' => 'Kiwi Lime',
        'Green' => 'Grass Green',
        'Aqua' => 'Ocean Aqua',
        'Blue' => 'Sky Blue',
        'Purple' => 'Grape Purple',
        'Magenta' => 'Berry Pop',
        'Brown' => 'Chocolate',
        _ => base,
      };
    }
    return '$lightPrefix$base';
  }
}
