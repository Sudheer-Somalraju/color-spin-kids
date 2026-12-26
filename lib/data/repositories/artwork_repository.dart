import 'dart:math' as math;
import 'package:material_ui/material_ui.dart';

import '../artworks/animal_artworks.dart';
import '../artworks/featured_scenes.dart';
import '../artworks/kids_play_artworks.dart';
import '../artworks/nature_vehicles_artworks.dart';
import '../artworks/treats_patterns_artworks.dart';
import '../../domain/models/color_palette.dart';
import '../../domain/models/coloring_object.dart';

/// Provides curated kid-friendly color palettes and 60 handcrafted coloring objects.
class ArtworkRepository {
  ArtworkRepository() {
    _objects = _buildColoringObjects();
  }

  late final List<ColoringObject> _objects;

  List<ColoringObject> get coloringObjects => List.unmodifiable(_objects);

  /// Ordered browsing categories for the home screen filter bar.
  static const List<String> categories = [
    'All',
    'Animals',
    'Kids & Play',
    'Nature',
    'Vehicles',
    'Space & Magic',
    'Treats',
    'Patterns',
    'My Sketches',
  ];

  List<ColorPalette> defaultPalettes() {
    return const [
      ColorPalette(
        id: 'rainbow',
        name: 'Rainbow',
        icon: Icons.looks_rounded,
        accentColor: Color(0xFFFF5A5F),
        colors: [
          Color(0xFFFF3B30), // Cherry Red
          Color(0xFFFF8C00), // Tangerine
          Color(0xFFFFD60A), // Sunshine Yellow
          Color(0xFF7ED957), // Lime
          Color(0xFF2ECC40), // Grass Green
          Color(0xFF00C2CB), // Aqua
          Color(0xFF2E86FF), // Sky Blue
          Color(0xFF5E5CE6), // Indigo
          Color(0xFFAF52DE), // Grape Purple
          Color(0xFFFF4D94), // Bubblegum Pink
          Color(0xFF8D5524), // Chocolate Brown
          Color(0xFFFFFFFF), // White
          Color(0xFF2B2D42), // Charcoal
        ],
      ),
      ColorPalette(
        id: 'glitter',
        name: 'Glitter',
        icon: Icons.diamond_rounded,
        accentColor: Color(0xFFD946EF),
        isGlitter: true,
        colors: [
          Color(0xFF7C3AED), // Galaxy Amethyst Glitter
          Color(0xFF06B6D4), // Peacock Teal Glitter
          Color(0xFFFFB703), // Liquid Gold Glitter
          Color(0xFFEC4899), // Hot Magenta Glitter
          Color(0xFF2563EB), // Royal Sapphire Glitter
          Color(0xFFE11D48), // Ruby Crimson Glitter
          Color(0xFF10B981), // Emerald Fairy Glitter
          Color(0xFFA21CAF), // Electric Orchid Glitter
          Color(0xFFF97316), // Fiery Amber Glitter
          Color(0xFF3B2F80), // Midnight Indigo Glitter
          Color(0xFFFB7185), // Rose Diamond Glitter
          Color(0xFF94A3B8), // Diamond Silver Glitter
        ],
      ),
      ColorPalette(
        id: 'pastel',
        name: 'Pastel',
        icon: Icons.cloud_rounded,
        accentColor: Color(0xFFF48FB1),
        colors: [
          Color(0xFFFFB3BA), // Cotton Candy
          Color(0xFFFFDFBA), // Peach Cream
          Color(0xFFFFFFBA), // Buttercup
          Color(0xFFBAFFC9), // Mint Leaf
          Color(0xFFBAE1FF), // Baby Blue
          Color(0xFFD7BAFF), // Lavender
          Color(0xFFFFC8DD), // Rose Blush
          Color(0xFFBDE0FE), // Powder Sky
          Color(0xFFA2D2FF), // Periwinkle
          Color(0xFFCDB4DB), // Lilac
          Color(0xFFFFE5D9), // Apricot Milk
          Color(0xFFCAFFBF), // Soft Pistachio
        ],
      ),
      ColorPalette(
        id: 'nature',
        name: 'Nature',
        icon: Icons.eco_rounded,
        accentColor: Color(0xFF2EB872),
        colors: [
          Color(0xFF2D6A4F), // Pine
          Color(0xFF52B788), // Meadow
          Color(0xFF95D5B2), // Sage
          Color(0xFFF4A261), // Sunset Sand
          Color(0xFFE76F51), // Terracotta
          Color(0xFFE9C46A), // Sunflower
          Color(0xFF264653), // Deep Pine Sea
          Color(0xFF2A9D8F), // Lagoon
          Color(0xFF4CC9F0), // River Sky
          Color(0xFF7F4F24), // Bark Brown
          Color(0xFFB08968), // Acorn
          Color(0xFFBC4749), // Wild Berry
        ],
      ),
      ColorPalette(
        id: 'neon',
        name: 'Neon Pop',
        icon: Icons.auto_awesome_rounded,
        accentColor: Color(0xFFFF2E93),
        colors: [
          Color(0xFFFF007F), // Hot Magenta
          Color(0xFFFF5E00), // Laser Orange
          Color(0xFFFFEA00), // Volt Yellow
          Color(0xFF39FF14), // Neon Green
          Color(0xFF00F5D4), // Cyber Mint
          Color(0xFF00BBF9), // Electric Blue
          Color(0xFF9B5DE5), // Ultra Violet
          Color(0xFFF15BB5), // Pop Pink
          Color(0xFFFF3864), // Neon Coral
          Color(0xFF3A86FF), // Plasma Blue
          Color(0xFF8338EC), // Cosmic Purple
          Color(0xFF1F1D36), // Space Dark
        ],
      ),
      ColorPalette(
        id: 'cozy',
        name: 'Earth',
        icon: Icons.pets_rounded,
        accentColor: Color(0xFFC68B59),
        colors: [
          Color(0xFFFFF3E2), // Warm Cream
          Color(0xFFFAD4B4), // Peach Tan
          Color(0xFFE6B17E), // Honey
          Color(0xFFC68B59), // Caramel
          Color(0xFF9C6644), // Teddy Brown
          Color(0xFF6F4518), // Chestnut
          Color(0xFF4A2C2A), // Espresso
          Color(0xFFD9AE94), // Sand Dune
          Color(0xFFE5989B), // Warm Cheek
          Color(0xFF6D6875), // Cozy Plum Grey
          Color(0xFF8D99AE), // Pebble
          Color(0xFF457B9D), // Denim
        ],
      ),
      ColorPalette(
        id: 'mixes',
        name: 'My Mixes',
        icon: Icons.palette_rounded,
        accentColor: Color(0xFF8E24AA),
        colors: [
          Color(0xFFFF7A59), // Starter Sunset
          Color(0xFF42D6A4), // Starter Ocean Mint
          Color(0xFFA363D9), // Starter Berry Mix
        ],
      ),
    ];
  }

  // ---------------------------------------------------------------------------
  // Vector Shape Helpers (1000 x 1000 normalized coloring space)
  // ---------------------------------------------------------------------------

  static Path _rectPath(double l, double t, double r, double b) =>
      Path()..addRect(Rect.fromLTRB(l, t, r, b));

  static Path _rrectPath(double l, double t, double r, double b, double rad) =>
      Path()..addRRect(RRect.fromLTRBR(l, t, r, b, Radius.circular(rad)));

  static Path _circlePath(double cx, double cy, double radius) =>
      Path()..addOval(Rect.fromCircle(center: Offset(cx, cy), radius: radius));

  static Path _ovalPath(double cx, double cy, double rx, double ry) =>
      Path()
        ..addOval(Rect.fromCenter(
          center: Offset(cx, cy),
          width: rx * 2,
          height: ry * 2,
        ));

  static Path _rotatedOvalPath(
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

  static Path _starPath(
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

  static Path _cloudPath(double cx, double cy, double scale) {
    final p = Path();
    final s = scale;
    p.moveTo(cx - 88 * s, cy + 28 * s);
    p.cubicTo(
      cx - 115 * s,
      cy + 28 * s,
      cx - 115 * s,
      cy - 18 * s,
      cx - 72 * s,
      cy - 20 * s,
    );
    p.cubicTo(
      cx - 65 * s,
      cy - 58 * s,
      cx - 12 * s,
      cy - 68 * s,
      cx + 10 * s,
      cy - 36 * s,
    );
    p.cubicTo(
      cx + 38 * s,
      cy - 62 * s,
      cx + 90 * s,
      cy - 42 * s,
      cx + 84 * s,
      cy - 6 * s,
    );
    p.cubicTo(
      cx + 116 * s,
      cy - 2 * s,
      cx + 114 * s,
      cy + 28 * s,
      cx + 80 * s,
      cy + 28 * s,
    );
    p.close();
    return p;
  }

  // ---------------------------------------------------------------------------
  // 60 Handcrafted Kids Coloring Objects & Styles
  // ---------------------------------------------------------------------------

  List<ColoringObject> _buildColoringObjects() {
    return [
      ...buildFeaturedScenes(),
      _buildDinoObject(),
      _buildPuppyObject(),
      _buildRocketObject(),
      _buildButterflyObject(),
      _buildCastleObject(),
      _buildSailboatObject(),
      _buildIceCreamObject(),
      _buildFlowerLadybugObject(),
      ...buildAnimalArtworks(),
      ...buildKidsPlayArtworks(),
      ...buildNatureAndVehicleArtworks(),
      ...buildTreatsAndPatternsArtworks(),
    ];
  }

  ColoringObject _buildDinoObject() {
    final bg = _rectPath(0, 0, 1000, 1000);

    final hill = Path()
      ..moveTo(0, 795)
      ..quadraticBezierTo(280, 725, 560, 775)
      ..quadraticBezierTo(820, 815, 1000, 755)
      ..lineTo(1000, 1000)
      ..lineTo(0, 1000)
      ..close();

    // 5 cute rounded spikes along back/neck
    Path spike(double x1, double y1, double tipX, double tipY, double x2, double y2) {
      return Path()
        ..moveTo(x1, y1)
        ..quadraticBezierTo(tipX, tipY, x2, y2)
        ..close();
    }

    final spike1 = spike(390, 265, 455, 225, 425, 330);
    final spike2 = spike(422, 340, 495, 315, 452, 415);
    final spike3 = spike(455, 425, 535, 395, 505, 485);
    final spike4 = spike(525, 475, 610, 425, 608, 505);
    final spike5 = spike(620, 508, 705, 475, 692, 558);

    // Friendly long-neck + round dino body + tail
    final dinoBody = Path()
      ..moveTo(230, 315)
      ..cubicTo(175, 305, 165, 215, 240, 195) // snout & forehead
      ..cubicTo(315, 172, 395, 210, 412, 295) // back of head
      ..cubicTo(428, 375, 452, 455, 505, 482) // back of neck
      ..cubicTo(595, 470, 685, 515, 728, 598) // rounded back
      ..cubicTo(785, 650, 868, 652, 912, 615) // tail top curve
      ..cubicTo(895, 705, 800, 755, 695, 745) // tail underside
      ..cubicTo(645, 765, 435, 765, 375, 725) // belly bottom
      ..cubicTo(325, 685, 332, 560, 338, 455) // chest & front of neck
      ..cubicTo(342, 390, 325, 355, 285, 345) // chin
      ..cubicTo(255, 342, 238, 332, 230, 315)
      ..close();

    final bellyPatch = Path()
      ..moveTo(348, 505)
      ..cubicTo(418, 510, 468, 578, 468, 668)
      ..cubicTo(468, 718, 435, 745, 390, 734)
      ..cubicTo(348, 700, 336, 595, 348, 505)
      ..close();

    final frontLeg = _rrectPath(412, 705, 506, 855, 38);
    final backLeg = _rrectPath(598, 705, 696, 855, 38);

    final spot1 = _circlePath(565, 560, 36);
    final spot2 = _circlePath(638, 618, 28);
    final spot3 = _circlePath(538, 646, 22);
    final cheek = _circlePath(292, 304, 24);
    final eyeWhite = _circlePath(276, 250, 24);

    final smile = Path()
      ..moveTo(205, 296)
      ..quadraticBezierTo(240, 325, 272, 306);
    final pupil = _circlePath(271, 250, 11);
    final eyeShine = _circlePath(267, 245, 4);
    final nostril = _circlePath(214, 258, 5.5);

    return ColoringObject(
      id: 'dino',
      title: 'Dino Pal',
      category: 'Animals',
      cardColor: const Color(0xFFE7F8EC),
      regions: [
        ColoringRegion(id: 'bg', label: 'Sky', path: bg, drawOutline: false),
        ColoringRegion(id: 'sun', label: 'Sun', path: _circlePath(845, 155, 74)),
        ColoringRegion(id: 'cloud', label: 'Cloud', path: _cloudPath(195, 130, 0.85)),
        ColoringRegion(id: 'hill', label: 'Grass Hill', path: hill),
        ColoringRegion(id: 'spike1', label: 'Spike 1', path: spike1),
        ColoringRegion(id: 'spike2', label: 'Spike 2', path: spike2),
        ColoringRegion(id: 'spike3', label: 'Spike 3', path: spike3),
        ColoringRegion(id: 'spike4', label: 'Spike 4', path: spike4),
        ColoringRegion(id: 'spike5', label: 'Spike 5', path: spike5),
        ColoringRegion(id: 'front_leg', label: 'Front Leg', path: frontLeg),
        ColoringRegion(id: 'back_leg', label: 'Back Leg', path: backLeg),
        ColoringRegion(id: 'body', label: 'Dino Body', path: dinoBody),
        ColoringRegion(id: 'belly', label: 'Belly', path: bellyPatch),
        ColoringRegion(id: 'spot1', label: 'Big Spot', path: spot1),
        ColoringRegion(id: 'spot2', label: 'Medium Spot', path: spot2),
        ColoringRegion(id: 'spot3', label: 'Little Spot', path: spot3),
        ColoringRegion(id: 'cheek', label: 'Cheek', path: cheek),
        ColoringRegion(id: 'eye', label: 'Eye', path: eyeWhite),
      ],
      detailLines: [
        ColoringDetailLine(path: smile, strokeWidth: 7.0),
        ColoringDetailLine(path: pupil, fill: true),
        ColoringDetailLine(
          path: eyeShine,
          fill: true,
          color: const Color(0xFFFFFFFF),
        ),
        ColoringDetailLine(path: nostril, fill: true),
      ],
      previewPalette: const {
        'bg': Color(0xFFD8F3FF),
        'sun': Color(0xFFFFD60A),
        'cloud': Color(0xFFFFFFFF),
        'hill': Color(0xFF7ED957),
        'body': Color(0xFF4AD295),
        'front_leg': Color(0xFF3CB87E),
        'back_leg': Color(0xFF3CB87E),
        'belly': Color(0xFFFFF1A8),
        'spike1': Color(0xFFFF8C00),
        'spike2': Color(0xFFFF8C00),
        'spike3': Color(0xFFFF8C00),
        'spike4': Color(0xFFFF8C00),
        'spike5': Color(0xFFFF8C00),
        'spot1': Color(0xFF2EB872),
        'spot2': Color(0xFF2EB872),
        'spot3': Color(0xFF2EB872),
        'cheek': Color(0xFFFF9EBB),
        'eye': Color(0xFFFFFFFF),
      },
    );
  }

  ColoringObject _buildRocketObject() {
    final bg = _rectPath(0, 0, 1000, 1000);

    final planetRing = _rotatedOvalPath(185, 225, 130, 34, -0.35);
    final planet = _circlePath(185, 225, 72);

    final moon = Path()
      ..moveTo(825, 118)
      ..cubicTo(892, 132, 912, 222, 854, 268)
      ..cubicTo(806, 304, 738, 286, 726, 240)
      ..cubicTo(778, 252, 838, 218, 836, 162)
      ..cubicTo(836, 144, 832, 130, 825, 118)
      ..close();

    final flameOuter = Path()
      ..moveTo(426, 730)
      ..quadraticBezierTo(395, 845, 500, 938)
      ..quadraticBezierTo(605, 845, 574, 730)
      ..close();

    final flameInner = Path()
      ..moveTo(460, 730)
      ..quadraticBezierTo(445, 810, 500, 875)
      ..quadraticBezierTo(555, 810, 540, 730)
      ..close();

    final leftFin = Path()
      ..moveTo(372, 548)
      ..cubicTo(286, 588, 255, 678, 274, 756)
      ..quadraticBezierTo(336, 718, 392, 716)
      ..close();

    final rightFin = Path()
      ..moveTo(628, 548)
      ..cubicTo(714, 588, 745, 678, 726, 756)
      ..quadraticBezierTo(664, 718, 608, 716)
      ..close();

    final body = Path()
      ..moveTo(500, 112)
      ..cubicTo(618, 232, 650, 445, 616, 728)
      ..lineTo(384, 728)
      ..cubicTo(350, 445, 382, 232, 500, 112)
      ..close();

    final nose = Path()
      ..moveTo(500, 112)
      ..cubicTo(558, 172, 594, 245, 610, 315)
      ..quadraticBezierTo(500, 342, 390, 315)
      ..cubicTo(406, 245, 442, 172, 500, 112)
      ..close();

    final stripe = Path()
      ..moveTo(378, 622)
      ..quadraticBezierTo(500, 646, 622, 622)
      ..lineTo(618, 686)
      ..quadraticBezierTo(500, 710, 382, 686)
      ..close();

    final centerFin = _rrectPath(480, 650, 520, 768, 18);
    final portholeRim = _circlePath(500, 465, 82);
    final portholeGlass = _circlePath(500, 465, 55);

    final glassGlint = Path()
      ..moveTo(466, 442)
      ..quadraticBezierTo(476, 422, 498, 424);

    return ColoringObject(
      id: 'rocket',
      title: 'Space Rocket',
      category: 'Space & Magic',
      cardColor: const Color(0xFFE9ECFF),
      regions: [
        ColoringRegion(id: 'bg', label: 'Space', path: bg, drawOutline: false),
        ColoringRegion(id: 'planet_ring', label: 'Planet Ring', path: planetRing),
        ColoringRegion(id: 'planet', label: 'Planet', path: planet),
        ColoringRegion(id: 'moon', label: 'Moon', path: moon),
        ColoringRegion(id: 'star1', label: 'Star 1', path: _starPath(155, 505, 42, 19)),
        ColoringRegion(id: 'star2', label: 'Star 2', path: _starPath(840, 460, 46, 21)),
        ColoringRegion(id: 'star3', label: 'Star 3', path: _starPath(215, 835, 36, 16)),
        ColoringRegion(id: 'star4', label: 'Star 4', path: _starPath(815, 805, 38, 17)),
        ColoringRegion(id: 'flame_outer', label: 'Big Flame', path: flameOuter),
        ColoringRegion(id: 'flame_inner', label: 'Inner Flame', path: flameInner),
        ColoringRegion(id: 'left_fin', label: 'Left Fin', path: leftFin),
        ColoringRegion(id: 'right_fin', label: 'Right Fin', path: rightFin),
        ColoringRegion(id: 'body', label: 'Rocket Body', path: body),
        ColoringRegion(id: 'nose', label: 'Nose Cone', path: nose),
        ColoringRegion(id: 'stripe', label: 'Stripe', path: stripe),
        ColoringRegion(id: 'center_fin', label: 'Center Fin', path: centerFin),
        ColoringRegion(id: 'porthole_rim', label: 'Window Frame', path: portholeRim),
        ColoringRegion(id: 'porthole_glass', label: 'Window Glass', path: portholeGlass),
      ],
      detailLines: [
        ColoringDetailLine(
          path: glassGlint,
          strokeWidth: 8.0,
          color: const Color(0xFFFFFFFF),
        ),
      ],
      previewPalette: const {
        'bg': Color(0xFF2B2D5C),
        'planet': Color(0xFFFF9F1C),
        'planet_ring': Color(0xFFFFE66D),
        'moon': Color(0xFFFFF3B0),
        'star1': Color(0xFFFFD60A),
        'star2': Color(0xFFFFD60A),
        'star3': Color(0xFF9BF6FF),
        'star4': Color(0xFFFFC6FF),
        'flame_outer': Color(0xFFFF595E),
        'flame_inner': Color(0xFFFFCA3A),
        'left_fin': Color(0xFFFF3B30),
        'right_fin': Color(0xFFFF3B30),
        'center_fin': Color(0xFFFF3B30),
        'body': Color(0xFFF8F9FA),
        'nose': Color(0xFFFF3B30),
        'stripe': Color(0xFF2E86FF),
        'porthole_rim': Color(0xFFFFCA3A),
        'porthole_glass': Color(0xFF72EFDD),
      },
    );
  }

  ColoringObject _buildButterflyObject() {
    final bg = _rectPath(0, 0, 1000, 1000);

    final leftUpperWing = Path()
      ..moveTo(476, 448)
      ..cubicTo(392, 232, 162, 178, 128, 326)
      ..cubicTo(100, 446, 224, 534, 466, 514)
      ..close();

    final rightUpperWing = Path()
      ..moveTo(524, 448)
      ..cubicTo(608, 232, 838, 178, 872, 326)
      ..cubicTo(900, 446, 776, 534, 534, 514)
      ..close();

    final leftLowerWing = Path()
      ..moveTo(466, 518)
      ..cubicTo(286, 522, 165, 616, 208, 738)
      ..cubicTo(246, 844, 412, 836, 478, 668)
      ..close();

    final rightLowerWing = Path()
      ..moveTo(534, 518)
      ..cubicTo(714, 522, 835, 616, 792, 738)
      ..cubicTo(754, 844, 588, 836, 522, 668)
      ..close();

    final body = _ovalPath(500, 560, 44, 186);
    final head = _circlePath(500, 328, 56);
    final leftBulb = _circlePath(395, 178, 24);
    final rightBulb = _circlePath(605, 178, 24);

    final antLeft = Path()
      ..moveTo(474, 282)
      ..quadraticBezierTo(445, 212, 410, 192);
    final antRight = Path()
      ..moveTo(526, 282)
      ..quadraticBezierTo(555, 212, 590, 192);
    final leftEye = _circlePath(480, 320, 8.5);
    final rightEye = _circlePath(520, 320, 8.5);
    final smile = Path()
      ..moveTo(482, 344)
      ..quadraticBezierTo(500, 362, 518, 344);
    final bodyStripes = Path()
      ..moveTo(462, 495)
      ..quadraticBezierTo(500, 512, 538, 495)
      ..moveTo(458, 558)
      ..quadraticBezierTo(500, 575, 542, 558)
      ..moveTo(464, 620)
      ..quadraticBezierTo(500, 636, 536, 620);

    return ColoringObject(
      id: 'butterfly',
      title: 'Butterfly',
      category: 'Nature',
      cardColor: const Color(0xFFFFEEF8),
      regions: [
        ColoringRegion(id: 'bg', label: 'Sky', path: bg, drawOutline: false),
        ColoringRegion(id: 'l_upper', label: 'Left Top Wing', path: leftUpperWing),
        ColoringRegion(id: 'r_upper', label: 'Right Top Wing', path: rightUpperWing),
        ColoringRegion(id: 'l_lower', label: 'Left Bottom Wing', path: leftLowerWing),
        ColoringRegion(id: 'r_lower', label: 'Right Bottom Wing', path: rightLowerWing),
        ColoringRegion(id: 'l_spot_big', label: 'Left Big Spot', path: _circlePath(276, 362, 64)),
        ColoringRegion(id: 'r_spot_big', label: 'Right Big Spot', path: _circlePath(724, 362, 64)),
        ColoringRegion(id: 'l_spot_in', label: 'Left Inner Dot', path: _circlePath(276, 362, 28)),
        ColoringRegion(id: 'r_spot_in', label: 'Right Inner Dot', path: _circlePath(724, 362, 28)),
        ColoringRegion(id: 'l_spot_top', label: 'Left Small Dot', path: _circlePath(378, 446, 26)),
        ColoringRegion(id: 'r_spot_top', label: 'Right Small Dot', path: _circlePath(622, 446, 26)),
        ColoringRegion(id: 'l_low_spot', label: 'Left Lower Spot', path: _rotatedOvalPath(324, 675, 58, 40, -0.45)),
        ColoringRegion(id: 'r_low_spot', label: 'Right Lower Spot', path: _rotatedOvalPath(676, 675, 58, 40, 0.45)),
        ColoringRegion(id: 'l_bulb', label: 'Left Antenna Tip', path: leftBulb),
        ColoringRegion(id: 'r_bulb', label: 'Right Antenna Tip', path: rightBulb),
        ColoringRegion(id: 'body', label: 'Body', path: body),
        ColoringRegion(id: 'head', label: 'Head', path: head),
      ],
      detailLines: [
        ColoringDetailLine(path: antLeft, strokeWidth: 8.0),
        ColoringDetailLine(path: antRight, strokeWidth: 8.0),
        ColoringDetailLine(path: bodyStripes, strokeWidth: 6.5),
        ColoringDetailLine(path: leftEye, fill: true),
        ColoringDetailLine(path: rightEye, fill: true),
        ColoringDetailLine(path: smile, strokeWidth: 6.5),
      ],
      previewPalette: const {
        'bg': Color(0xFFFFF9E2),
        'l_upper': Color(0xFFFF5E99),
        'r_upper': Color(0xFFFF5E99),
        'l_lower': Color(0xFFAF52DE),
        'r_lower': Color(0xFFAF52DE),
        'l_spot_big': Color(0xFFFFD60A),
        'r_spot_big': Color(0xFFFFD60A),
        'l_spot_in': Color(0xFF00C2CB),
        'r_spot_in': Color(0xFF00C2CB),
        'l_spot_top': Color(0xFFFFB3BA),
        'r_spot_top': Color(0xFFFFB3BA),
        'l_low_spot': Color(0xFF72EFDD),
        'r_low_spot': Color(0xFF72EFDD),
        'l_bulb': Color(0xFFFF8C00),
        'r_bulb': Color(0xFFFF8C00),
        'body': Color(0xFF5E5CE6),
        'head': Color(0xFFFFCA3A),
      },
    );
  }

  ColoringObject _buildCastleObject() {
    final bg = _rectPath(0, 0, 1000, 1000);

    final hill = Path()
      ..moveTo(0, 775)
      ..quadraticBezierTo(500, 695, 1000, 775)
      ..lineTo(1000, 1000)
      ..lineTo(0, 1000)
      ..close();

    final road = Path()
      ..moveTo(430, 785)
      ..quadraticBezierTo(405, 895, 340, 1000)
      ..lineTo(660, 1000)
      ..quadraticBezierTo(595, 895, 570, 785)
      ..close();

    // Main wall with battlements
    final wall = Path()
      ..moveTo(285, 505)
      ..lineTo(345, 505)
      ..lineTo(345, 538)
      ..lineTo(405, 538)
      ..lineTo(405, 505)
      ..lineTo(595, 505)
      ..lineTo(595, 538)
      ..lineTo(655, 538)
      ..lineTo(655, 505)
      ..lineTo(715, 505)
      ..lineTo(715, 790)
      ..lineTo(285, 790)
      ..close();

    final leftTower = _rectPath(175, 395, 305, 790);
    final rightTower = _rectPath(695, 395, 825, 790);
    final centerTower = _rectPath(412, 290, 588, 505);

    Path coneRoof(double l, double r, double baseY, double peakY) {
      return Path()
        ..moveTo(l - 18, baseY)
        ..lineTo((l + r) / 2, peakY)
        ..lineTo(r + 18, baseY)
        ..close();
    }

    Path flagPath(double poleX, double topY) {
      return Path()
        ..moveTo(poleX, topY)
        ..lineTo(poleX + 76, topY + 22)
        ..lineTo(poleX, topY + 46)
        ..close();
    }

    Path archPath(double l, double r, double topY, double bottomY) {
      final w = r - l;
      final archR = w / 2;
      return Path()
        ..moveTo(l, bottomY)
        ..lineTo(l, topY + archR)
        ..arcToPoint(
          Offset(r, topY + archR),
          radius: Radius.circular(archR),
        )
        ..lineTo(r, bottomY)
        ..close();
    }

    final poles = Path()
      ..moveTo(240, 225)
      ..lineTo(240, 150)
      ..moveTo(500, 130)
      ..lineTo(500, 62)
      ..moveTo(760, 225)
      ..lineTo(760, 150);

    final doorLines = Path()
      ..moveTo(500, 595)
      ..lineTo(500, 790)
      ..moveTo(426, 692)
      ..lineTo(574, 692);

    return ColoringObject(
      id: 'castle',
      title: 'Magic Castle',
      category: 'Space & Magic',
      cardColor: const Color(0xFFF3EBFF),
      regions: [
        ColoringRegion(id: 'bg', label: 'Sky', path: bg, drawOutline: false),
        ColoringRegion(id: 'sun', label: 'Sun', path: _circlePath(132, 132, 62)),
        ColoringRegion(id: 'cloud', label: 'Cloud', path: _cloudPath(825, 138, 0.78)),
        ColoringRegion(id: 'hill', label: 'Green Hill', path: hill),
        ColoringRegion(id: 'road', label: 'Castle Path', path: road),
        ColoringRegion(id: 'center_tower', label: 'Center Tower', path: centerTower),
        ColoringRegion(id: 'wall', label: 'Castle Wall', path: wall),
        ColoringRegion(id: 'left_tower', label: 'Left Tower', path: leftTower),
        ColoringRegion(id: 'right_tower', label: 'Right Tower', path: rightTower),
        ColoringRegion(id: 'left_roof', label: 'Left Roof', path: coneRoof(175, 305, 395, 225)),
        ColoringRegion(id: 'center_roof', label: 'Center Roof', path: coneRoof(412, 588, 290, 130)),
        ColoringRegion(id: 'right_roof', label: 'Right Roof', path: coneRoof(695, 825, 395, 225)),
        ColoringRegion(id: 'left_flag', label: 'Left Flag', path: flagPath(240, 152)),
        ColoringRegion(id: 'center_flag', label: 'Top Flag', path: flagPath(500, 64)),
        ColoringRegion(id: 'right_flag', label: 'Right Flag', path: flagPath(760, 152)),
        ColoringRegion(id: 'left_win', label: 'Left Window', path: archPath(214, 266, 468, 560)),
        ColoringRegion(id: 'center_win', label: 'Top Window', path: archPath(468, 532, 355, 455)),
        ColoringRegion(id: 'right_win', label: 'Right Window', path: archPath(734, 786, 468, 560)),
        ColoringRegion(id: 'door', label: 'Castle Gate', path: archPath(425, 575, 595, 790)),
      ],
      detailLines: [
        ColoringDetailLine(path: poles, strokeWidth: 7.5),
        ColoringDetailLine(path: doorLines, strokeWidth: 6.5),
      ],
      previewPalette: const {
        'bg': Color(0xFFCAE9FF),
        'sun': Color(0xFFFFD60A),
        'cloud': Color(0xFFFFFFFF),
        'hill': Color(0xFF7ED957),
        'road': Color(0xFFFAD4B4),
        'wall': Color(0xFFFFF3E2),
        'left_tower': Color(0xFFFFE5D9),
        'right_tower': Color(0xFFFFE5D9),
        'center_tower': Color(0xFFFFF3E2),
        'left_roof': Color(0xFFAF52DE),
        'center_roof': Color(0xFFFF4D94),
        'right_roof': Color(0xFFAF52DE),
        'left_flag': Color(0xFFFFD60A),
        'center_flag': Color(0xFF00C2CB),
        'right_flag': Color(0xFFFFD60A),
        'left_win': Color(0xFF4CC9F0),
        'center_win': Color(0xFFFFD60A),
        'right_win': Color(0xFF4CC9F0),
        'door': Color(0xFF9C6644),
      },
    );
  }

  ColoringObject _buildPuppyObject() {
    final bg = _rectPath(0, 0, 1000, 1000);
    final grass = _ovalPath(500, 845, 420, 95);

    final tail = Path()
      ..moveTo(640, 695)
      ..cubicTo(735, 685, 782, 608, 752, 558)
      ..cubicTo(726, 526, 686, 552, 688, 605)
      ..cubicTo(688, 636, 668, 655, 638, 660)
      ..close();

    final body = Path()
      ..moveTo(355, 515)
      ..cubicTo(302, 598, 298, 745, 355, 818)
      ..lineTo(645, 818)
      ..cubicTo(702, 745, 698, 598, 645, 515)
      ..close();

    final belly = _ovalPath(500, 685, 92, 112);

    final leftEar = Path()
      ..moveTo(368, 232)
      ..cubicTo(255, 222, 204, 345, 242, 466)
      ..cubicTo(270, 522, 342, 496, 362, 412)
      ..close();

    final rightEar = Path()
      ..moveTo(632, 232)
      ..cubicTo(745, 222, 796, 345, 758, 466)
      ..cubicTo(730, 522, 658, 496, 638, 412)
      ..close();

    final head = _ovalPath(500, 340, 168, 152);
    final eyePatch = _rotatedOvalPath(424, 310, 54, 46, -0.25);
    final muzzle = _ovalPath(500, 396, 86, 58);
    final nose = Path()
      ..moveTo(462, 368)
      ..quadraticBezierTo(500, 354, 538, 368)
      ..quadraticBezierTo(542, 400, 500, 414)
      ..quadraticBezierTo(458, 400, 462, 368)
      ..close();
    final tongue = Path()
      ..moveTo(476, 434)
      ..lineTo(524, 434)
      ..lineTo(524, 476)
      ..arcToPoint(const Offset(476, 476), radius: const Radius.circular(24))
      ..close();

    final collar = _rrectPath(368, 476, 632, 526, 24);
    final tag = _circlePath(500, 550, 30);

    final leftPaw = _rrectPath(358, 756, 462, 845, 42);
    final rightPaw = _rrectPath(538, 756, 642, 845, 42);

    // Cute bone beside puppy
    final bone = Path()
      ..addRRect(RRect.fromLTRBR(748, 782, 878, 822, const Radius.circular(14)))
      ..addOval(Rect.fromCircle(center: const Offset(742, 782), radius: 22))
      ..addOval(Rect.fromCircle(center: const Offset(742, 822), radius: 22))
      ..addOval(Rect.fromCircle(center: const Offset(884, 782), radius: 22))
      ..addOval(Rect.fromCircle(center: const Offset(884, 822), radius: 22));

    final leftEye = _circlePath(428, 308, 16);
    final rightEye = _circlePath(572, 308, 16);
    final eyeShineL = _circlePath(422, 302, 5.5);
    final eyeShineR = _circlePath(566, 302, 5.5);
    final mouth = Path()
      ..moveTo(500, 414)
      ..lineTo(500, 432)
      ..moveTo(462, 426)
      ..quadraticBezierTo(482, 446, 500, 432)
      ..quadraticBezierTo(518, 446, 538, 426);

    return ColoringObject(
      id: 'puppy',
      title: 'Cute Puppy',
      category: 'Animals',
      cardColor: const Color(0xFFFFF4E6),
      regions: [
        ColoringRegion(id: 'bg', label: 'Background', path: bg, drawOutline: false),
        ColoringRegion(id: 'grass', label: 'Grass Patch', path: grass),
        ColoringRegion(id: 'tail', label: 'Tail', path: tail),
        ColoringRegion(id: 'body', label: 'Body', path: body),
        ColoringRegion(id: 'belly', label: 'Belly', path: belly),
        ColoringRegion(id: 'left_ear', label: 'Left Ear', path: leftEar),
        ColoringRegion(id: 'right_ear', label: 'Right Ear', path: rightEar),
        ColoringRegion(id: 'head', label: 'Head', path: head),
        ColoringRegion(id: 'eye_patch', label: 'Eye Spot', path: eyePatch),
        ColoringRegion(id: 'muzzle', label: 'Snout', path: muzzle),
        ColoringRegion(id: 'tongue', label: 'Tongue', path: tongue),
        ColoringRegion(id: 'nose', label: 'Nose', path: nose),
        ColoringRegion(id: 'collar', label: 'Collar', path: collar),
        ColoringRegion(id: 'tag', label: 'Collar Tag', path: tag),
        ColoringRegion(id: 'left_paw', label: 'Left Paw', path: leftPaw),
        ColoringRegion(id: 'right_paw', label: 'Right Paw', path: rightPaw),
        ColoringRegion(id: 'bone', label: 'Dog Bone', path: bone),
      ],
      detailLines: [
        ColoringDetailLine(path: leftEye, fill: true),
        ColoringDetailLine(path: rightEye, fill: true),
        ColoringDetailLine(path: eyeShineL, fill: true, color: const Color(0xFFFFFFFF)),
        ColoringDetailLine(path: eyeShineR, fill: true, color: const Color(0xFFFFFFFF)),
        ColoringDetailLine(path: mouth, strokeWidth: 6.5),
      ],
      previewPalette: const {
        'bg': Color(0xFFE3F8FF),
        'grass': Color(0xFF7ED957),
        'tail': Color(0xFFC68B59),
        'body': Color(0xFFE6B17E),
        'belly': Color(0xFFFFF3E2),
        'left_ear': Color(0xFF9C6644),
        'right_ear': Color(0xFF9C6644),
        'head': Color(0xFFE6B17E),
        'eye_patch': Color(0xFF9C6644),
        'muzzle': Color(0xFFFFF3E2),
        'nose': Color(0xFF3A2D28),
        'tongue': Color(0xFFFF6B9D),
        'collar': Color(0xFFFF3B30),
        'tag': Color(0xFFFFD60A),
        'left_paw': Color(0xFFFFF3E2),
        'right_paw': Color(0xFFFFF3E2),
        'bone': Color(0xFFFFFFFF),
      },
    );
  }

  ColoringObject _buildSailboatObject() {
    final bg = _rectPath(0, 0, 1000, 1000);

    final backWave = Path()
      ..moveTo(0, 742)
      ..quadraticBezierTo(125, 696, 250, 742)
      ..quadraticBezierTo(375, 788, 500, 742)
      ..quadraticBezierTo(625, 696, 750, 742)
      ..quadraticBezierTo(875, 788, 1000, 742)
      ..lineTo(1000, 1000)
      ..lineTo(0, 1000)
      ..close();

    final frontWave = Path()
      ..moveTo(0, 835)
      ..quadraticBezierTo(140, 788, 280, 835)
      ..quadraticBezierTo(420, 882, 560, 835)
      ..quadraticBezierTo(700, 788, 840, 835)
      ..quadraticBezierTo(920, 862, 1000, 835)
      ..lineTo(1000, 1000)
      ..lineTo(0, 1000)
      ..close();

    final mast = _rrectPath(478, 155, 506, 540, 10);

    final mainSail = Path()
      ..moveTo(516, 175)
      ..cubicTo(682, 265, 755, 395, 764, 514)
      ..quadraticBezierTo(638, 496, 516, 514)
      ..close();

    final jibSail = Path()
      ..moveTo(468, 224)
      ..quadraticBezierTo(318, 365, 246, 514)
      ..quadraticBezierTo(356, 496, 468, 514)
      ..close();

    final flag = Path()
      ..moveTo(492, 118)
      ..lineTo(594, 146)
      ..lineTo(492, 174)
      ..close();

    final cabin = _rrectPath(358, 526, 642, 608, 22);

    final hull = Path()
      ..moveTo(192, 596)
      ..lineTo(808, 596)
      ..cubicTo(780, 712, 725, 765, 645, 772)
      ..lineTo(355, 772)
      ..cubicTo(275, 765, 220, 712, 192, 596)
      ..close();

    final hullStripe = Path()
      ..moveTo(208, 646)
      ..lineTo(792, 646)
      ..lineTo(775, 696)
      ..lineTo(225, 696)
      ..close();

    final sunRays = Path();
    for (var i = 0; i < 8; i++) {
      final a = i * math.pi / 4;
      sunRays.moveTo(825 + math.cos(a) * 86, 165 + math.sin(a) * 86);
      sunRays.lineTo(825 + math.cos(a) * 116, 165 + math.sin(a) * 116);
    }

    return ColoringObject(
      id: 'boat',
      title: 'Sailboat',
      category: 'Vehicles',
      cardColor: const Color(0xFFE4F6FF),
      regions: [
        ColoringRegion(id: 'bg', label: 'Sky', path: bg, drawOutline: false),
        ColoringRegion(id: 'sun', label: 'Sun', path: _circlePath(825, 165, 68)),
        ColoringRegion(id: 'cloud1', label: 'Cloud', path: _cloudPath(225, 155, 0.85)),
        ColoringRegion(id: 'mast', label: 'Mast', path: mast),
        ColoringRegion(id: 'flag', label: 'Flag', path: flag),
        ColoringRegion(id: 'main_sail', label: 'Big Sail', path: mainSail),
        ColoringRegion(id: 'jib_sail', label: 'Front Sail', path: jibSail),
        ColoringRegion(id: 'cabin', label: 'Cabin', path: cabin),
        ColoringRegion(id: 'hull', label: 'Boat Hull', path: hull),
        ColoringRegion(id: 'hull_stripe', label: 'Hull Stripe', path: hullStripe),
        ColoringRegion(id: 'port1', label: 'Porthole 1', path: _circlePath(360, 671, 26)),
        ColoringRegion(id: 'port2', label: 'Porthole 2', path: _circlePath(500, 671, 26)),
        ColoringRegion(id: 'port3', label: 'Porthole 3', path: _circlePath(640, 671, 26)),
        ColoringRegion(id: 'back_wave', label: 'Back Wave', path: backWave),
        ColoringRegion(id: 'front_wave', label: 'Front Wave', path: frontWave),
      ],
      detailLines: [
        ColoringDetailLine(path: sunRays, strokeWidth: 7.5),
      ],
      previewPalette: const {
        'bg': Color(0xFFCAE9FF),
        'sun': Color(0xFFFFD60A),
        'cloud1': Color(0xFFFFFFFF),
        'mast': Color(0xFF8D5524),
        'flag': Color(0xFFFF3B30),
        'main_sail': Color(0xFFFFFFFF),
        'jib_sail': Color(0xFFFFE66D),
        'cabin': Color(0xFF72EFDD),
        'hull': Color(0xFFFF595E),
        'hull_stripe': Color(0xFF2E86FF),
        'port1': Color(0xFFFFF3B0),
        'port2': Color(0xFFFFF3B0),
        'port3': Color(0xFFFFF3B0),
        'back_wave': Color(0xFF4CC9F0),
        'front_wave': Color(0xFF2E86FF),
      },
    );
  }

  ColoringObject _buildIceCreamObject() {
    final bg = _rectPath(0, 0, 1000, 1000);

    final cone = Path()
      ..moveTo(332, 540)
      ..lineTo(668, 540)
      ..lineTo(524, 902)
      ..quadraticBezierTo(500, 938, 476, 902)
      ..close();

    final coneStripe1 = Path()
      ..moveTo(366, 622)
      ..lineTo(634, 622)
      ..lineTo(612, 676)
      ..lineTo(388, 676)
      ..close();

    final coneStripe2 = Path()
      ..moveTo(414, 742)
      ..lineTo(586, 742)
      ..lineTo(564, 796)
      ..lineTo(436, 796)
      ..close();

    final leftScoop = _circlePath(395, 458, 128);
    final rightScoop = _circlePath(605, 458, 128);
    final topScoop = _circlePath(500, 315, 138);

    final syrup = Path()
      ..moveTo(380, 266)
      ..cubicTo(418, 178, 582, 178, 620, 266)
      ..cubicTo(626, 298, 596, 318, 580, 296)
      ..cubicTo(566, 276, 554, 344, 526, 342)
      ..cubicTo(498, 340, 496, 286, 470, 294)
      ..cubicTo(444, 302, 434, 348, 408, 336)
      ..cubicTo(384, 324, 374, 292, 380, 266)
      ..close();

    final cherry = _circlePath(500, 146, 50);
    final cherryStem = Path()
      ..moveTo(505, 98)
      ..quadraticBezierTo(525, 50, 568, 58);

    final waffleLines = Path()
      ..moveTo(420, 540)
      ..lineTo(522, 875)
      ..moveTo(580, 540)
      ..lineTo(478, 875);

    return ColoringObject(
      id: 'icecream',
      title: 'Ice Cream',
      category: 'Treats',
      cardColor: const Color(0xFFFFEDF2),
      regions: [
        ColoringRegion(id: 'bg', label: 'Backdrop', path: bg, drawOutline: false),
        ColoringRegion(id: 'spark1', label: 'Star 1', path: _starPath(175, 225, 44, 18, points: 4)),
        ColoringRegion(id: 'spark2', label: 'Star 2', path: _starPath(825, 255, 48, 20, points: 4)),
        ColoringRegion(id: 'spark3', label: 'Star 3', path: _starPath(200, 685, 38, 16, points: 4)),
        ColoringRegion(id: 'spark4', label: 'Star 4', path: _starPath(805, 650, 40, 17, points: 4)),
        ColoringRegion(id: 'cone', label: 'Waffle Cone', path: cone),
        ColoringRegion(id: 'cone_s1', label: 'Cone Band 1', path: coneStripe1),
        ColoringRegion(id: 'cone_s2', label: 'Cone Band 2', path: coneStripe2),
        ColoringRegion(id: 'left_scoop', label: 'Left Scoop', path: leftScoop),
        ColoringRegion(id: 'right_scoop', label: 'Right Scoop', path: rightScoop),
        ColoringRegion(id: 'top_scoop', label: 'Top Scoop', path: topScoop),
        ColoringRegion(id: 'syrup', label: 'Yummy Topping', path: syrup),
        ColoringRegion(id: 'sprinkle1', label: 'Sprinkle 1', path: _rotatedOvalPath(358, 466, 26, 12, -0.5)),
        ColoringRegion(id: 'sprinkle2', label: 'Sprinkle 2', path: _rotatedOvalPath(432, 496, 26, 12, 0.45)),
        ColoringRegion(id: 'sprinkle3', label: 'Sprinkle 3', path: _rotatedOvalPath(575, 488, 26, 12, -0.35)),
        ColoringRegion(id: 'sprinkle4', label: 'Sprinkle 4', path: _rotatedOvalPath(645, 452, 26, 12, 0.55)),
        ColoringRegion(id: 'sprinkle5', label: 'Sprinkle 5', path: _rotatedOvalPath(452, 376, 24, 11, 0.3)),
        ColoringRegion(id: 'sprinkle6', label: 'Sprinkle 6', path: _rotatedOvalPath(556, 372, 24, 11, -0.45)),
        ColoringRegion(id: 'cherry', label: 'Cherry', path: cherry),
      ],
      detailLines: [
        ColoringDetailLine(path: cherryStem, strokeWidth: 8.5),
        ColoringDetailLine(path: waffleLines, strokeWidth: 5.5),
      ],
      previewPalette: const {
        'bg': Color(0xFFFFF5FA),
        'spark1': Color(0xFFFFD60A),
        'spark2': Color(0xFF72EFDD),
        'spark3': Color(0xFFFFC8DD),
        'spark4': Color(0xFFD7BAFF),
        'cone': Color(0xFFE6B17E),
        'cone_s1': Color(0xFFD99B66),
        'cone_s2': Color(0xFFD99B66),
        'left_scoop': Color(0xFFFFB3BA),
        'right_scoop': Color(0xFFBAFFC9),
        'top_scoop': Color(0xFFFFF3B0),
        'syrup': Color(0xFF8D5524),
        'sprinkle1': Color(0xFFFF3B30),
        'sprinkle2': Color(0xFF2E86FF),
        'sprinkle3': Color(0xFFFFD60A),
        'sprinkle4': Color(0xFFAF52DE),
        'sprinkle5': Color(0xFF00C2CB),
        'sprinkle6': Color(0xFFFF4D94),
        'cherry': Color(0xFFFF3B30),
      },
    );
  }

  ColoringObject _buildFlowerLadybugObject() {
    final bg = _rectPath(0, 0, 1000, 1000);

    final potBody = Path()
      ..moveTo(332, 682)
      ..lineTo(668, 682)
      ..lineTo(618, 922)
      ..lineTo(382, 922)
      ..close();

    final potStripe = Path()
      ..moveTo(352, 775)
      ..lineTo(648, 775)
      ..lineTo(638, 830)
      ..lineTo(362, 830)
      ..close();

    final potRim = _rrectPath(292, 622, 708, 688, 26);
    final stem = _rrectPath(482, 405, 518, 628, 12);

    final leftLeaf = Path()
      ..moveTo(484, 578)
      ..cubicTo(365, 582, 248, 534, 224, 466)
      ..cubicTo(318, 434, 434, 468, 484, 535)
      ..close();

    final rightLeaf = Path()
      ..moveTo(516, 575)
      ..cubicTo(638, 594, 772, 558, 816, 488)
      ..cubicTo(725, 440, 584, 462, 516, 532)
      ..close();

    // 8 petals evenly placed around (500, 305)
    final petals = <ColoringRegion>[];
    const centerX = 500.0;
    const centerY = 305.0;
    for (var i = 0; i < 8; i++) {
      final angle = i * (math.pi / 4);
      final px = centerX + math.cos(angle) * 128;
      final py = centerY + math.sin(angle) * 128;
      petals.add(
        ColoringRegion(
          id: 'petal_$i',
          label: 'Petal ${i + 1}',
          path: _rotatedOvalPath(px, py, 72, 46, angle),
        ),
      );
    }

    final flowerCenter = _circlePath(centerX, centerY, 84);

    // Cute ladybug resting on right leaf
    final bugShell = _rotatedOvalPath(682, 512, 54, 40, -0.2);
    final bugHead = _circlePath(734, 498, 24);
    final bugSpot1 = _circlePath(662, 502, 11);
    final bugSpot2 = _circlePath(695, 526, 11);
    final bugSpot3 = _circlePath(692, 492, 9);

    final flowerFace = Path()
      ..moveTo(470, 322)
      ..quadraticBezierTo(500, 352, 530, 322);
    final fEyeL = _circlePath(472, 286, 10);
    final fEyeR = _circlePath(528, 286, 10);
    final bugSplit = Path()
      ..moveTo(632, 522)
      ..lineTo(722, 502);

    return ColoringObject(
      id: 'flower',
      title: 'Happy Flower',
      category: 'Nature',
      cardColor: const Color(0xFFFFF8DC),
      regions: [
        ColoringRegion(id: 'bg', label: 'Sky', path: bg, drawOutline: false),
        ColoringRegion(id: 'sun', label: 'Sun', path: _circlePath(142, 142, 68)),
        ColoringRegion(id: 'pot', label: 'Flower Pot', path: potBody),
        ColoringRegion(id: 'pot_stripe', label: 'Pot Stripe', path: potStripe),
        ColoringRegion(id: 'pot_rim', label: 'Pot Rim', path: potRim),
        ColoringRegion(id: 'stem', label: 'Stem', path: stem),
        ColoringRegion(id: 'left_leaf', label: 'Left Leaf', path: leftLeaf),
        ColoringRegion(id: 'right_leaf', label: 'Right Leaf', path: rightLeaf),
        ...petals,
        ColoringRegion(id: 'center', label: 'Flower Face', path: flowerCenter),
        ColoringRegion(id: 'bug_head', label: 'Ladybug Head', path: bugHead),
        ColoringRegion(id: 'bug_shell', label: 'Ladybug Shell', path: bugShell),
        ColoringRegion(id: 'bug_s1', label: 'Bug Spot 1', path: bugSpot1),
        ColoringRegion(id: 'bug_s2', label: 'Bug Spot 2', path: bugSpot2),
        ColoringRegion(id: 'bug_s3', label: 'Bug Spot 3', path: bugSpot3),
      ],
      detailLines: [
        ColoringDetailLine(path: flowerFace, strokeWidth: 7.0),
        ColoringDetailLine(path: fEyeL, fill: true),
        ColoringDetailLine(path: fEyeR, fill: true),
        ColoringDetailLine(path: bugSplit, strokeWidth: 5.5),
      ],
      previewPalette: const {
        'bg': Color(0xFFDCF6FF),
        'sun': Color(0xFFFFD60A),
        'pot': Color(0xFFE76F51),
        'pot_stripe': Color(0xFFFFD60A),
        'pot_rim': Color(0xFFF4A261),
        'stem': Color(0xFF2ECC40),
        'left_leaf': Color(0xFF52B788),
        'right_leaf': Color(0xFF52B788),
        'petal_0': Color(0xFFFF5E99),
        'petal_1': Color(0xFFFF8C00),
        'petal_2': Color(0xFFFFD60A),
        'petal_3': Color(0xFF7ED957),
        'petal_4': Color(0xFF00C2CB),
        'petal_5': Color(0xFF2E86FF),
        'petal_6': Color(0xFFAF52DE),
        'petal_7': Color(0xFFFF4D94),
        'center': Color(0xFFFFE119),
        'bug_head': Color(0xFF2B2D42),
        'bug_shell': Color(0xFFFF3B30),
        'bug_s1': Color(0xFF2B2D42),
        'bug_s2': Color(0xFF2B2D42),
        'bug_s3': Color(0xFF2B2D42),
      },
    );
  }
}
