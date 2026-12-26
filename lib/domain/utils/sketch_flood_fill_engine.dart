import 'dart:math' as math;
import 'dart:typed_data';

import 'package:material_ui/material_ui.dart';

import '../models/user_sketch.dart';

/// Fast pure-Dart sketch line extractor and scanline flood-fill engine.
///
/// Converts an uploaded drawing/photo (RGBA bytes) into:
/// 1. [lineMask]: binary barrier grid (1 = sketch line wall, 0 = fillable paper)
/// 2. [lineOverlayRgba]: transparent-background dark outline layer drawn on top
/// 3. [fillPixels]: RGBA pixel buffer that supports instant tap-to-fill flood fill
class SketchFloodFillEngine {
  SketchFloodFillEngine({
    required this.width,
    required this.height,
    required Uint8List sourceRgba,
    SketchLineStrength strength = SketchLineStrength.normal,
  })  : _sourceRgba = Uint8List.fromList(sourceRgba),
        _strength = strength {
    final total = width * height;
    _lineMask = Uint8List(total);
    _lineOverlayRgba = Uint8List(total * 4);
    _fillPixels = Uint32List(total);
    _fillPixels.fillRange(0, total, _packRgba(255, 255, 255, 255));
    rebuildLineMask(strength);
  }

  final int width;
  final int height;
  final Uint8List _sourceRgba;

  SketchLineStrength _strength;
  late final Uint8List _lineMask;
  late final Uint8List _lineOverlayRgba;
  late final Uint32List _fillPixels;

  SketchLineStrength get strength => _strength;
  Uint8List get lineOverlayRgba => _lineOverlayRgba;
  Uint8List get fillRgbaBytes => _fillPixels.buffer.asUint8List();

  /// Packs R, G, B, A into little-endian RGBA8888 Uint32 matching Flutter's PixelFormat.rgba8888.
  static int _packRgba(int r, int g, int b, int a) {
    return (r & 0xFF) |
        ((g & 0xFF) << 8) |
        ((b & 0xFF) << 16) |
        ((a & 0xFF) << 24);
  }

  static int colorToRgba32(Color color) {
    final r = (color.r * 255.0).round().clamp(0, 255);
    final g = (color.g * 255.0).round().clamp(0, 255);
    final b = (color.b * 255.0).round().clamp(0, 255);
    return _packRgba(r, g, b, 255);
  }

  /// Extracts crisp dark outlines from [_sourceRgba] using adaptive paper-white detection.
  void rebuildLineMask(SketchLineStrength newStrength) {
    _strength = newStrength;
    final total = width * height;

    // 1. Build luminance histogram to detect paper-white level (handles warm/dim paper photos!)
    final hist = Int32List(256);
    final lum = Uint8List(total);
    for (var i = 0; i < total; i++) {
      final off = i * 4;
      final a = _sourceRgba[off + 3];
      if (a < 32) {
        lum[i] = 255;
        hist[255]++;
      } else {
        // Composite over white in case uploaded PNG has transparency
        final alpha = a / 255.0;
        final r = (_sourceRgba[off] * alpha + 255 * (1 - alpha)).round();
        final g = (_sourceRgba[off + 1] * alpha + 255 * (1 - alpha)).round();
        final b = (_sourceRgba[off + 2] * alpha + 255 * (1 - alpha)).round();
        final l = ((299 * r + 587 * g + 114 * b) ~/ 1000).clamp(0, 255);
        lum[i] = l;
        hist[l]++;
      }
    }

    // 85th percentile luminance approximates the clean paper background brightness
    var accum = 0;
    final target85 = (total * 0.85).round();
    var paperWhite = 245;
    for (var v = 0; v < 256; v++) {
      accum += hist[v];
      if (accum >= target85) {
        paperWhite = v.clamp(165, 255);
        break;
      }
    }

    final cutoff = (paperWhite - newStrength.contrastDrop).clamp(70, 232);
    final softBand = (cutoff + 28).clamp(cutoff + 1, 250);

    for (var i = 0; i < total; i++) {
      final l = lum[i];
      final off = i * 4;
      if (l <= cutoff) {
        _lineMask[i] = 1;
        // Crisp storybook charcoal ink line
        _lineOverlayRgba[off] = 35;
        _lineOverlayRgba[off + 1] = 37;
        _lineOverlayRgba[off + 2] = 51;
        _lineOverlayRgba[off + 3] = 255;
      } else if (l < softBand) {
        _lineMask[i] = 0;
        // Smooth anti-aliased edge alpha for crisp visual lines
        final t = 1.0 - (l - cutoff) / (softBand - cutoff);
        _lineOverlayRgba[off] = 35;
        _lineOverlayRgba[off + 1] = 37;
        _lineOverlayRgba[off + 2] = 51;
        _lineOverlayRgba[off + 3] = (t * 210).round().clamp(0, 255);
      } else {
        _lineMask[i] = 0;
        _lineOverlayRgba[off] = 0;
        _lineOverlayRgba[off + 1] = 0;
        _lineOverlayRgba[off + 2] = 0;
        _lineOverlayRgba[off + 3] = 0;
      }
    }
  }

  /// Creates an immutable snapshot of the current fill pixels for undo/redo.
  Uint32List captureFillSnapshot() => Uint32List.fromList(_fillPixels);

  /// Restores a previously captured fill snapshot.
  void restoreFillSnapshot(Uint32List snapshot) {
    if (snapshot.length == _fillPixels.length) {
      _fillPixels.setAll(0, snapshot);
    }
  }

  /// Resets all painted fill pixels back to pure white paper.
  void clearFills() {
    _fillPixels.fillRange(0, _fillPixels.length, _packRgba(255, 255, 255, 255));
  }

  /// Checks if the pixel at ([x], [y]) is a fillable area (not an outline).
  bool isFillable(int x, int y) {
    if (x < 0 || x >= width || y < 0 || y >= height) return false;
    return _lineMask[y * width + x] == 0;
  }

  /// Performs a fast scanline flood fill starting at ([startX], [startY]).
  ///
  /// When [isGlitter] is true, adds deterministic metallic sheen and bright
  /// sparkle specks inside the filled region.
  /// Returns `true` if any pixels changed.
  bool floodFill(
    int startX,
    int startY,
    Color fillColor, {
    bool isGlitter = false,
  }) {
    if (startX < 0 || startX >= width || startY < 0 || startY >= height) {
      return false;
    }

    // If the kid tapped directly on a thin outline pixel, nudge within 2px for a fillable neighbor
    var sx = startX;
    var sy = startY;
    if (_lineMask[sy * width + sx] != 0) {
      var found = false;
      for (var r = 1; r <= 2 && !found; r++) {
        for (var dy = -r; dy <= r && !found; dy++) {
          for (var dx = -r; dx <= r && !found; dx++) {
            final nx = startX + dx;
            final ny = startY + dy;
            if (nx >= 0 &&
                nx < width &&
                ny >= 0 &&
                ny < height &&
                _lineMask[ny * width + nx] == 0) {
              sx = nx;
              sy = ny;
              found = true;
            }
          }
        }
      }
      if (!found) return false;
    }

    final startIdx = sy * width + sx;
    final replacement = colorToRgba32(fillColor);
    final target = _fillPixels[startIdx];
    if (!isGlitter && target == replacement) return false;

    final total = width * height;
    final visited = Uint8List(total);
    final stack = Int32List(total);
    var sp = 0;

    stack[sp++] = startIdx;
    visited[startIdx] = 1;

    var filledCount = 0;
    final boundaryBleed = <int>[];
    final glitterIndices = isGlitter ? <int>[] : null;

    // For glitter fills or re-filling over an already-speckled glitter region,
    // allow matching within the enclosed outline walls (_lineMask == 0).
    // Check if the tapped pixel neighborhood already has multi-tone glitter speckles.
    var targetIsSpeckled = false;
    if (sx > 1 && sx < width - 2 && sy > 1 && sy < height - 2) {
      var diffs = 0;
      for (var dy = -2; dy <= 2; dy++) {
        for (var dx = -2; dx <= 2; dx++) {
          final nIdx = (sy + dy) * width + (sx + dx);
          if (_lineMask[nIdx] == 0 && _fillPixels[nIdx] != target) {
            diffs++;
          }
        }
      }
      targetIsSpeckled = diffs >= 3;
    }

    bool matchesTarget(int idx) {
      if (_lineMask[idx] != 0) return false;
      if (visited[idx] != 0) return false;
      if (targetIsSpeckled) {
        // Fill cleanly across all glitter speckle pixels until the dark outline wall
        return true;
      }
      if (isGlitter) {
        final p = _fillPixels[idx];
        if (p == target) return true;
        final dr = ((p & 0xFF) - (target & 0xFF)).abs();
        final dg = (((p >> 8) & 0xFF) - ((target >> 8) & 0xFF)).abs();
        final db = (((p >> 16) & 0xFF) - ((target >> 16) & 0xFF)).abs();
        return dr + dg + db < 42;
      }
      return _fillPixels[idx] == target;
    }

    while (sp > 0) {
      final seed = stack[--sp];
      final y = seed ~/ width;
      var x = seed - y * width;

      final rowStart = y * width;
      while (x > 0 &&
          _lineMask[rowStart + x - 1] == 0 &&
          visited[rowStart + x - 1] == 0 &&
          matchesTarget(rowStart + x - 1)) {
        x--;
      }

      var spanAbove = false;
      var spanBelow = false;

      while (x < width) {
        final idx = rowStart + x;
        if (_lineMask[idx] != 0) {
          boundaryBleed.add(idx);
          break;
        }
        if (visited[idx] != 0 && idx != seed) {
          break;
        }
        if (idx != seed && !matchesTarget(idx)) {
          break;
        }

        _fillPixels[idx] = replacement;
        visited[idx] = 1;
        filledCount++;
        glitterIndices?.add(idx);

        if (x > 0 && _lineMask[idx - 1] != 0) {
          boundaryBleed.add(idx - 1);
        }

        if (y > 0) {
          final upIdx = idx - width;
          if (_lineMask[upIdx] != 0) {
            boundaryBleed.add(upIdx);
            spanAbove = false;
          } else if (matchesTarget(upIdx)) {
            if (!spanAbove) {
              stack[sp++] = upIdx;
              visited[upIdx] = 1;
              spanAbove = true;
            }
          } else {
            spanAbove = false;
          }
        }

        if (y < height - 1) {
          final downIdx = idx + width;
          if (_lineMask[downIdx] != 0) {
            boundaryBleed.add(downIdx);
            spanBelow = false;
          } else if (matchesTarget(downIdx)) {
            if (!spanBelow) {
              stack[sp++] = downIdx;
              visited[downIdx] = 1;
              spanBelow = true;
            }
          } else {
            spanBelow = false;
          }
        }

        x++;
      }
    }

    for (final bIdx in boundaryBleed) {
      _fillPixels[bIdx] = replacement;
    }

    if (glitterIndices != null && glitterIndices.isNotEmpty) {
      final hsl = HSLColor.fromColor(fillColor);
      final isNeutral = hsl.saturation < 0.16;

      final deepBase = colorToRgba32(
        HSLColor.fromAHSL(
          1.0,
          hsl.hue,
          isNeutral ? 0.14 : math.max(hsl.saturation, 0.84).clamp(0.0, 1.0),
          (hsl.lightness * 0.54).clamp(0.12, 0.44),
        ).toColor(),
      );
      final brightTone = colorToRgba32(
        HSLColor.fromAHSL(
          1.0,
          hsl.hue,
          isNeutral ? 0.10 : math.max(hsl.saturation, 0.92).clamp(0.0, 1.0),
          (hsl.lightness + 0.24).clamp(0.66, 0.88),
        ).toColor(),
      );
      final prismWarm = colorToRgba32(
        isNeutral
            ? const Color(0xFFFFD6F6)
            : HSLColor.fromAHSL(1.0, (hsl.hue + 36.0) % 360.0, 0.96, 0.66).toColor(),
      );
      final prismCool = colorToRgba32(
        isNeutral
            ? const Color(0xFFB5ECFF)
            : HSLColor.fromAHSL(1.0, (hsl.hue - 38.0 + 360.0) % 360.0, 0.96, 0.64)
                .toColor(),
      );
      final prismAccent = colorToRgba32(
        isNeutral
            ? const Color(0xFFFFF0A6)
            : HSLColor.fromAHSL(1.0, (hsl.hue + 145.0) % 360.0, 0.95, 0.72).toColor(),
      );
      final whiteSparkle = _packRgba(255, 255, 255, 255);

      // Stamp dense holographic glitter dust + soft bokeh glow patches + crisp white cross-stars
      final starCenters = <int>[];
      for (final idx in glitterIndices) {
        final py = idx ~/ width;
        final px = idx - py * width;

        // Subtle bokeh wave modulation across macro blocks
        final wave = math.sin(px * 0.09 + py * 0.07) * math.cos(px * 0.05 - py * 0.11);

        final gx = px >> 1;
        final gy = py >> 1;
        var h = gx * 374761393 + gy * 668265263;
        h = ((h ^ (h >> 13)) * 1274126177) & 0x7FFFFFFF;
        final mod = h % 19;

        if (mod == 0) {
          _fillPixels[idx] = whiteSparkle;
          if ((px & 1) == 0 && (py & 1) == 0 && (h % 95) == 0) {
            starCenters.add(idx);
          }
        } else if (mod == 1 || mod == 2) {
          _fillPixels[idx] = brightTone;
        } else if (mod == 3 || mod == 4) {
          _fillPixels[idx] = prismWarm;
        } else if (mod == 5 || mod == 6) {
          _fillPixels[idx] = prismCool;
        } else if (mod == 7) {
          _fillPixels[idx] = prismAccent;
        } else if (mod == 8 || mod == 9 || wave < -0.25) {
          _fillPixels[idx] = deepBase;
        }
      }

      // Add crisp 4-point white starburst crosses at hotspot centers (staying strictly inside filled pixels)
      for (final cIdx in starCenters) {
        final cy = cIdx ~/ width;
        final cx = cIdx - cy * width;
        for (var arm = -3; arm <= 3; arm++) {
          final hx = cx + arm;
          if (hx >= 0 && hx < width) {
            final i = cy * width + hx;
            if (visited[i] != 0) _fillPixels[i] = whiteSparkle;
          }
          final vy = cy + arm;
          if (vy >= 0 && vy < height) {
            final i = vy * width + cx;
            if (visited[i] != 0) _fillPixels[i] = whiteSparkle;
          }
        }
      }
    }

    return filledCount > 0;
  }

  /// Helper to compute normalized [0..width-1] pixel coordinates from 0..1000 canvas point.
  (int, int) canvasToPixel(Offset canvasPoint, double canvasSize) {
    final px = ((canvasPoint.dx / canvasSize) * width).floor().clamp(0, width - 1);
    final py = ((canvasPoint.dy / canvasSize) * height).floor().clamp(0, height - 1);
    return (px, py);
  }

  /// Counts how many outline pixels were detected (useful for diagnostics/tests).
  int get linePixelCount {
    var c = 0;
    for (var i = 0; i < _lineMask.length; i++) {
      if (_lineMask[i] != 0) c++;
    }
    return c;
  }

  /// Creates a simple sample sketch RGBA buffer (used for tests).
  static Uint8List createTestCircleSketch(int size) {
    final rgba = Uint8List(size * size * 4);
    rgba.fillRange(0, rgba.length, 255);
    final cx = size / 2;
    final cy = size / 2;
    final r = size * 0.32;
    for (var y = 0; y < size; y++) {
      for (var x = 0; x < size; x++) {
        final d = math.sqrt((x - cx) * (x - cx) + (y - cy) * (y - cy));
        if ((d - r).abs() <= 2.5) {
          final off = (y * size + x) * 4;
          rgba[off] = 20;
          rgba[off + 1] = 20;
          rgba[off + 2] = 20;
          rgba[off + 3] = 255;
        }
      }
    }
    return rgba;
  }
}
