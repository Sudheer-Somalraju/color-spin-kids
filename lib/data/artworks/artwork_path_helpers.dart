import 'dart:math' as math;
import 'package:material_ui/material_ui.dart';

/// Shared geometric and organic vector path builders in 1000x1000 canvas space.
class ArtPath {
  const ArtPath._();

  static Path rect(double l, double t, double r, double b) =>
      Path()..addRect(Rect.fromLTRB(l, t, r, b));

  static Path rrect(double l, double t, double r, double b, double rad) =>
      Path()..addRRect(RRect.fromLTRBR(l, t, r, b, Radius.circular(rad)));

  static Path circle(double cx, double cy, double radius) =>
      Path()..addOval(Rect.fromCircle(center: Offset(cx, cy), radius: radius));

  static Path oval(double cx, double cy, double rx, double ry) =>
      Path()
        ..addOval(Rect.fromCenter(
          center: Offset(cx, cy),
          width: rx * 2,
          height: ry * 2,
        ));

  static Path rotatedOval(
    double cx,
    double cy,
    double rx,
    double ry,
    double angleRad,
  ) {
    final base = Path()
      ..addOval(Rect.fromCenter(
        center: Offset.zero,
        width: rx * 2,
        height: ry * 2,
      ));
    final matrix = Matrix4.identity()
      ..translateByDouble(cx, cy, 0.0, 1.0)
      ..rotateZ(angleRad);
    return base.transform(matrix.storage);
  }

  static Path rotatedRRect(
    double cx,
    double cy,
    double w,
    double h,
    double rad,
    double angleRad,
  ) {
    final base = Path()
      ..addRRect(RRect.fromRectAndRadius(
        Rect.fromCenter(center: Offset.zero, width: w, height: h),
        Radius.circular(rad),
      ));
    final matrix = Matrix4.identity()
      ..translateByDouble(cx, cy, 0.0, 1.0)
      ..rotateZ(angleRad);
    return base.transform(matrix.storage);
  }

  static Path polygon(List<Offset> pts) {
    final p = Path();
    if (pts.isEmpty) return p;
    p.moveTo(pts.first.dx, pts.first.dy);
    for (var i = 1; i < pts.length; i++) {
      p.lineTo(pts[i].dx, pts[i].dy);
    }
    p.close();
    return p;
  }

  static Path regularPolygon(
    double cx,
    double cy,
    double radius,
    int sides, {
    double rotation = -math.pi / 2,
  }) {
    final pts = <Offset>[];
    for (var i = 0; i < sides; i++) {
      final a = rotation + i * (2 * math.pi / sides);
      pts.add(Offset(cx + math.cos(a) * radius, cy + math.sin(a) * radius));
    }
    return polygon(pts);
  }

  static Path star(
    double cx,
    double cy,
    double outerR,
    double innerR, {
    int points = 5,
    double rotation = -math.pi / 2,
  }) {
    final path = Path();
    final step = math.pi / points;
    for (var i = 0; i < points * 2; i++) {
      final r = i.isEven ? outerR : innerR;
      final a = rotation + i * step;
      final x = cx + math.cos(a) * r;
      final y = cy + math.sin(a) * r;
      if (i == 0) {
        path.moveTo(x, y);
      } else {
        path.lineTo(x, y);
      }
    }
    path.close();
    return path;
  }

  static Path heart(double cx, double cy, double size) {
    final s = size;
    return Path()
      ..moveTo(cx, cy + s * 0.72)
      ..cubicTo(cx - s * 1.15, cy + s * 0.1, cx - s * 1.05, cy - s * 0.85, cx, cy - s * 0.25)
      ..cubicTo(cx + s * 1.05, cy - s * 0.85, cx + s * 1.15, cy + s * 0.1, cx, cy + s * 0.72)
      ..close();
  }

  static Path cloud(double cx, double cy, double scale) {
    final p = Path();
    final s = scale;
    p.moveTo(cx - 88 * s, cy + 28 * s);
    p.cubicTo(cx - 115 * s, cy + 28 * s, cx - 115 * s, cy - 18 * s, cx - 72 * s, cy - 20 * s);
    p.cubicTo(cx - 65 * s, cy - 58 * s, cx - 12 * s, cy - 68 * s, cx + 10 * s, cy - 36 * s);
    p.cubicTo(cx + 38 * s, cy - 62 * s, cx + 90 * s, cy - 42 * s, cx + 84 * s, cy - 6 * s);
    p.cubicTo(cx + 116 * s, cy - 2 * s, cx + 114 * s, cy + 28 * s, cx + 80 * s, cy + 28 * s);
    p.close();
    return p;
  }

  static Path hill(double leftY, double peakX, double peakY, double rightY) {
    return Path()
      ..moveTo(0, leftY)
      ..quadraticBezierTo(peakX, peakY, 1000, rightY)
      ..lineTo(1000, 1000)
      ..lineTo(0, 1000)
      ..close();
  }

  static Path wave(double baseY, double amp, {int crests = 4}) {
    final p = Path()..moveTo(0, baseY);
    final step = 1000.0 / (crests * 2);
    for (var i = 0; i < crests * 2; i++) {
      final ctrlX = i * step + step / 2;
      final ctrlY = i.isEven ? baseY - amp : baseY + amp;
      final endX = (i + 1) * step;
      p.quadraticBezierTo(ctrlX, ctrlY, endX, baseY);
    }
    p
      ..lineTo(1000, 1000)
      ..lineTo(0, 1000)
      ..close();
    return p;
  }

  static Path leaf(double x1, double y1, double x2, double y2, double bulge) {
    final mx = (x1 + x2) / 2;
    final my = (y1 + y2) / 2;
    final dx = x2 - x1;
    final dy = y2 - y1;
    final len = math.max(1.0, math.sqrt(dx * dx + dy * dy));
    final nx = -dy / len * bulge;
    final ny = dx / len * bulge;
    return Path()
      ..moveTo(x1, y1)
      ..quadraticBezierTo(mx + nx, my + ny, x2, y2)
      ..quadraticBezierTo(mx - nx, my - ny, x1, y1)
      ..close();
  }

  static Path teardrop(double tipX, double tipY, double baseX, double baseY, double width) {
    final dx = baseX - tipX;
    final dy = baseY - tipY;
    final len = math.max(1.0, math.sqrt(dx * dx + dy * dy));
    final nx = -dy / len * width;
    final ny = dx / len * width;
    final midX = tipX + dx * 0.72;
    final midY = tipY + dy * 0.72;
    return Path()
      ..moveTo(tipX, tipY)
      ..quadraticBezierTo(midX + nx, midY + ny, baseX, baseY)
      ..quadraticBezierTo(midX - nx, midY - ny, tipX, tipY)
      ..close();
  }

  static Path arch(double l, double r, double topY, double bottomY) {
    final archR = (r - l) / 2;
    return Path()
      ..moveTo(l, bottomY)
      ..lineTo(l, topY + archR)
      ..arcToPoint(Offset(r, topY + archR), radius: Radius.circular(archR))
      ..lineTo(r, bottomY)
      ..close();
  }

  static Path sunRays(double cx, double cy, double rIn, double rOut, {int count = 8}) {
    final p = Path();
    for (var i = 0; i < count; i++) {
      final a = i * (2 * math.pi / count);
      p.moveTo(cx + math.cos(a) * rIn, cy + math.sin(a) * rIn);
      p.lineTo(cx + math.cos(a) * rOut, cy + math.sin(a) * rOut);
    }
    return p;
  }

  static Path smile(double cx, double cy, double halfW, double depth) {
    return Path()
      ..moveTo(cx - halfW, cy)
      ..quadraticBezierTo(cx, cy + depth, cx + halfW, cy);
  }

  static Path wedge(double cx, double cy, double rInner, double rOuter, double startRad, double sweepRad) {
    final p = Path();
    if (rInner <= 0.1) {
      p.moveTo(cx, cy);
      p.lineTo(cx + math.cos(startRad) * rOuter, cy + math.sin(startRad) * rOuter);
      p.arcTo(
        Rect.fromCircle(center: Offset(cx, cy), radius: rOuter),
        startRad,
        sweepRad,
        false,
      );
      p.close();
    } else {
      p.moveTo(cx + math.cos(startRad) * rOuter, cy + math.sin(startRad) * rOuter);
      p.arcTo(
        Rect.fromCircle(center: Offset(cx, cy), radius: rOuter),
        startRad,
        sweepRad,
        false,
      );
      p.lineTo(cx + math.cos(startRad + sweepRad) * rInner, cy + math.sin(startRad + sweepRad) * rInner);
      p.arcTo(
        Rect.fromCircle(center: Offset(cx, cy), radius: rInner),
        startRad + sweepRad,
        -sweepRad,
        false,
      );
      p.close();
    }
    return p;
  }
}
