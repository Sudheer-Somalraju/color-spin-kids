import 'dart:math' as math;
import 'package:material_ui/material_ui.dart';

import '../../domain/models/coloring_object.dart';
import 'artwork_path_helpers.dart';

/// 14 Space/Magic, Treats, and Mandala/Pattern coloring styles!
List<ColoringObject> buildTreatsAndPatternsArtworks() {
  return [
    _friendlyUnicorn(),
    _smilingRobot(),
    _friendlyUfo(),
    _treasureIsland(),
    _birthdayCake(),
    _yummyCupcake(),
    _sweetWatermelon(),
    _donutParty(),
    _fruitBasket(),
    _flowerMandala(),
    _starburstKaleidoscope(),
    _heartGardenPattern(),
    _geometricGems(),
    _stainedGlassSun(),
  ];
}

ColoringObject _friendlyUnicorn() {
  return ColoringObject(
    id: 'unicorn',
    title: 'Happy Unicorn',
    category: 'Space & Magic',
    cardColor: const Color(0xFFFFEFF9),
    regions: [
      ColoringRegion(id: 'bg', label: 'Magic Sky', path: ArtPath.rect(0, 0, 1000, 1000), drawOutline: false),
      ColoringRegion(id: 'star1', label: 'Star 1', path: ArtPath.star(165, 195, 42, 18)),
      ColoringRegion(id: 'star2', label: 'Star 2', path: ArtPath.star(835, 195, 44, 19)),
      ColoringRegion(id: 'cloud', label: 'Fluffy Cloud', path: ArtPath.hill(785, 500, 735, 785)),
      ColoringRegion(id: 'tail1', label: 'Tail Stripe 1', path: ArtPath.rotatedOval(205, 615, 95, 52, -0.5)),
      ColoringRegion(id: 'tail2', label: 'Tail Stripe 2', path: ArtPath.rotatedOval(225, 665, 86, 46, -0.25)),
      ColoringRegion(id: 'leg1', label: 'Leg 1', path: ArtPath.rrect(325, 635, 385, 815, 22)),
      ColoringRegion(id: 'leg2', label: 'Leg 2', path: ArtPath.rrect(405, 635, 465, 815, 22)),
      ColoringRegion(id: 'leg3', label: 'Leg 3', path: ArtPath.rrect(555, 635, 615, 815, 22)),
      ColoringRegion(id: 'leg4', label: 'Leg 4', path: ArtPath.rrect(635, 635, 695, 815, 22)),
      ColoringRegion(id: 'body', label: 'Unicorn Body', path: ArtPath.oval(495, 595, 195, 118)),
      ColoringRegion(id: 'heart_mark', label: 'Heart Mark', path: ArtPath.heart(425, 595, 48)),
      ColoringRegion(id: 'neck', label: 'Neck', path: ArtPath.rotatedRRect(635, 445, 98, 225, 42, 0.25)),
      ColoringRegion(id: 'mane1', label: 'Mane Top', path: ArtPath.circle(575, 315, 56)),
      ColoringRegion(id: 'mane2', label: 'Mane Mid', path: ArtPath.circle(555, 405, 56)),
      ColoringRegion(id: 'mane3', label: 'Mane Low', path: ArtPath.circle(545, 495, 52)),
      ColoringRegion(id: 'horn', label: 'Magic Horn', path: ArtPath.polygon([const Offset(715, 265), const Offset(825, 125), const Offset(765, 295)])),
      ColoringRegion(id: 'ear', label: 'Ear', path: ArtPath.leaf(665, 295, 655, 205, 22)),
      ColoringRegion(id: 'head', label: 'Head', path: ArtPath.rotatedOval(725, 355, 112, 78, 0.22)),
      ColoringRegion(id: 'muzzle', label: 'Snout', path: ArtPath.circle(810, 385, 48)),
    ],
    detailLines: [
      ColoringDetailLine(path: ArtPath.circle(728, 342, 13), fill: true),
      ColoringDetailLine(path: ArtPath.smile(812, 398, 20, 12), strokeWidth: 6.0),
    ],
    previewPalette: const {
      'bg': Color(0xFFF3EBFF),
      'star1': Color(0xFFFFD60A),
      'star2': Color(0xFFFFD60A),
      'cloud': Color(0xFFFFFFFF),
      'body': Color(0xFFFFFFFF),
      'neck': Color(0xFFFFFFFF),
      'head': Color(0xFFFFFFFF),
      'ear': Color(0xFFFFFFFF),
      'leg1': Color(0xFFFFFFFF),
      'leg2': Color(0xFFFFFFFF),
      'leg3': Color(0xFFFFFFFF),
      'leg4': Color(0xFFFFFFFF),
      'muzzle': Color(0xFFFFC8DD),
      'horn': Color(0xFFFFD60A),
      'mane1': Color(0xFFFF4D94),
      'mane2': Color(0xFF4CC9F0),
      'mane3': Color(0xFFAF52DE),
      'tail1': Color(0xFFFF4D94),
      'tail2': Color(0xFF4CC9F0),
      'heart_mark': Color(0xFFFF6B9D),
    },
  );
}

ColoringObject _smilingRobot() {
  return ColoringObject(
    id: 'robot',
    title: 'Smiling Robot',
    category: 'Space & Magic',
    cardColor: const Color(0xFFEAF3FF),
    regions: [
      ColoringRegion(id: 'bg', label: 'Lab Backdrop', path: ArtPath.rect(0, 0, 1000, 1000), drawOutline: false),
      ColoringRegion(id: 'ant_ball', label: 'Antenna Glow', path: ArtPath.circle(500, 115, 38)),
      ColoringRegion(id: 'ear_l', label: 'Left Dial', path: ArtPath.rrect(265, 255, 325, 365, 18)),
      ColoringRegion(id: 'ear_r', label: 'Right Dial', path: ArtPath.rrect(675, 255, 735, 365, 18)),
      ColoringRegion(id: 'head', label: 'Robot Head', path: ArtPath.rrect(315, 195, 685, 425, 46)),
      ColoringRegion(id: 'visor', label: 'Screen Face', path: ArtPath.rrect(365, 245, 635, 345, 26)),
      ColoringRegion(id: 'arm_l', label: 'Left Arm', path: ArtPath.rrect(165, 485, 285, 565, 28)),
      ColoringRegion(id: 'arm_r', label: 'Right Arm', path: ArtPath.rrect(715, 485, 835, 565, 28)),
      ColoringRegion(id: 'leg_l', label: 'Left Leg', path: ArtPath.rrect(365, 755, 455, 885, 24)),
      ColoringRegion(id: 'leg_r', label: 'Right Leg', path: ArtPath.rrect(545, 755, 635, 885, 24)),
      ColoringRegion(id: 'foot_l', label: 'Left Boot', path: ArtPath.rrect(325, 855, 475, 920, 26)),
      ColoringRegion(id: 'foot_r', label: 'Right Boot', path: ArtPath.rrect(525, 855, 675, 920, 26)),
      ColoringRegion(id: 'body', label: 'Robot Body', path: ArtPath.rrect(275, 445, 725, 765, 48)),
      ColoringRegion(id: 'panel', label: 'Chest Panel', path: ArtPath.rrect(345, 505, 655, 695, 28)),
      ColoringRegion(id: 'heart', label: 'Power Heart', path: ArtPath.heart(445, 595, 56)),
      ColoringRegion(id: 'btn1', label: 'Button 1', path: ArtPath.circle(575, 555, 26)),
      ColoringRegion(id: 'btn2', label: 'Button 2', path: ArtPath.circle(575, 635, 26)),
    ],
    detailLines: [
      ColoringDetailLine(
        path: Path()
          ..moveTo(500, 152)
          ..lineTo(500, 195),
        strokeWidth: 10.0,
      ),
      ColoringDetailLine(path: ArtPath.circle(445, 295, 22), fill: true, color: const Color(0xFFFFD60A)),
      ColoringDetailLine(path: ArtPath.circle(555, 295, 22), fill: true, color: const Color(0xFFFFD60A)),
      ColoringDetailLine(path: ArtPath.smile(500, 368, 56, 28), strokeWidth: 7.5),
    ],
    previewPalette: const {
      'bg': Color(0xFFE8F4FF),
      'ant_ball': Color(0xFFFF595E),
      'head': Color(0xFF4CC9F0),
      'body': Color(0xFF2E86FF),
      'visor': Color(0xFF2B2D42),
      'ear_l': Color(0xFFFFD60A),
      'ear_r': Color(0xFFFFD60A),
      'arm_l': Color(0xFF4CC9F0),
      'arm_r': Color(0xFF4CC9F0),
      'leg_l': Color(0xFF4CC9F0),
      'leg_r': Color(0xFF4CC9F0),
      'foot_l': Color(0xFFFF8C00),
      'foot_r': Color(0xFFFF8C00),
      'panel': Color(0xFFFFFFFF),
      'heart': Color(0xFFFF4D94),
      'btn1': Color(0xFF2ECC40),
      'btn2': Color(0xFFFFD60A),
    },
  );
}

ColoringObject _friendlyUfo() {
  return ColoringObject(
    id: 'ufo',
    title: 'Friendly UFO',
    category: 'Space & Magic',
    cardColor: const Color(0xFFEDE8FF),
    regions: [
      ColoringRegion(id: 'bg', label: 'Galaxy', path: ArtPath.rect(0, 0, 1000, 1000), drawOutline: false),
      ColoringRegion(id: 'star1', label: 'Star 1', path: ArtPath.star(165, 195, 44, 19)),
      ColoringRegion(id: 'star2', label: 'Star 2', path: ArtPath.star(835, 215, 44, 19)),
      ColoringRegion(id: 'star3', label: 'Star 3', path: ArtPath.star(815, 765, 38, 17)),
      ColoringRegion(id: 'planet', label: 'Planet', path: ArtPath.circle(175, 795, 92)),
      ColoringRegion(id: 'beam', label: 'Glow Beam', path: ArtPath.polygon([const Offset(395, 585), const Offset(605, 585), const Offset(735, 945), const Offset(265, 945)])),
      ColoringRegion(id: 'dome', label: 'Glass Dome', path: ArtPath.arch(305, 695, 205, 465)),
      ColoringRegion(id: 'alien', label: 'Friendly Alien', path: ArtPath.oval(500, 375, 78, 72)),
      ColoringRegion(id: 'saucer', label: 'Spaceship Ring', path: ArtPath.oval(500, 495, 365, 118)),
      ColoringRegion(id: 'light1', label: 'Light 1', path: ArtPath.circle(265, 495, 32)),
      ColoringRegion(id: 'light2', label: 'Light 2', path: ArtPath.circle(420, 525, 32)),
      ColoringRegion(id: 'light3', label: 'Light 3', path: ArtPath.circle(580, 525, 32)),
      ColoringRegion(id: 'light4', label: 'Light 4', path: ArtPath.circle(735, 495, 32)),
    ],
    detailLines: [
      ColoringDetailLine(path: ArtPath.circle(472, 365, 12), fill: true),
      ColoringDetailLine(path: ArtPath.circle(528, 365, 12), fill: true),
      ColoringDetailLine(path: ArtPath.smile(500, 395, 24, 14), strokeWidth: 6.0),
    ],
    previewPalette: const {
      'bg': Color(0xFF2B2D5C),
      'star1': Color(0xFFFFD60A),
      'star2': Color(0xFFFFD60A),
      'star3': Color(0xFF72EFDD),
      'planet': Color(0xFFFF8C00),
      'beam': Color(0xFFFFF3B0),
      'dome': Color(0xFF9BF6FF),
      'alien': Color(0xFF7ED957),
      'saucer': Color(0xFFAF52DE),
      'light1': Color(0xFFFF4D94),
      'light2': Color(0xFFFFD60A),
      'light3': Color(0xFF00F5D4),
      'light4': Color(0xFFFF4D94),
    },
  );
}

ColoringObject _treasureIsland() {
  return ColoringObject(
    id: 'treasure_island',
    title: 'Treasure Island',
    category: 'Space & Magic',
    cardColor: const Color(0xFFFFF6E0),
    regions: [
      ColoringRegion(id: 'bg', label: 'Sky', path: ArtPath.rect(0, 0, 1000, 1000), drawOutline: false),
      ColoringRegion(id: 'sun', label: 'Sun', path: ArtPath.circle(835, 145, 66)),
      ColoringRegion(id: 'sea', label: 'Ocean', path: ArtPath.wave(725, 38, crests: 4)),
      ColoringRegion(id: 'island', label: 'Sandy Island', path: ArtPath.oval(500, 775, 385, 138)),
      ColoringRegion(id: 'palm_trunk', label: 'Palm Trunk', path: ArtPath.rotatedRRect(295, 485, 52, 325, 22, -0.18)),
      ColoringRegion(id: 'palm1', label: 'Palm Leaf 1', path: ArtPath.leaf(265, 325, 95, 255, 38)),
      ColoringRegion(id: 'palm2', label: 'Palm Leaf 2', path: ArtPath.leaf(265, 325, 445, 245, 38)),
      ColoringRegion(id: 'palm3', label: 'Palm Leaf 3', path: ArtPath.leaf(265, 325, 235, 155, 36)),
      ColoringRegion(id: 'palm4', label: 'Palm Leaf 4', path: ArtPath.leaf(265, 325, 115, 405, 34)),
      ColoringRegion(id: 'chest_lid', label: 'Chest Lid', path: ArtPath.arch(485, 765, 495, 595)),
      ColoringRegion(id: 'chest_box', label: 'Treasure Chest', path: ArtPath.rrect(485, 585, 765, 735, 16)),
      ColoringRegion(id: 'chest_lock', label: 'Gold Lock', path: ArtPath.rrect(598, 565, 652, 635, 12)),
      ColoringRegion(id: 'gem1', label: 'Ruby Gem', path: ArtPath.regularPolygon(425, 745, 32, 6)),
      ColoringRegion(id: 'gem2', label: 'Coin Stack', path: ArtPath.circle(815, 745, 32)),
    ],
    detailLines: const [],
    previewPalette: const {
      'bg': Color(0xFFCAE9FF),
      'sun': Color(0xFFFFD60A),
      'sea': Color(0xFF2E86FF),
      'island': Color(0xFFFFE6A7),
      'palm_trunk': Color(0xFF9C6644),
      'palm1': Color(0xFF2ECC40),
      'palm2': Color(0xFF52B788),
      'palm3': Color(0xFF2ECC40),
      'palm4': Color(0xFF52B788),
      'chest_lid': Color(0xFF8D5524),
      'chest_box': Color(0xFFC68B59),
      'chest_lock': Color(0xFFFFD60A),
      'gem1': Color(0xFFFF3B30),
      'gem2': Color(0xFFFFD60A),
    },
  );
}

ColoringObject _birthdayCake() {
  return ColoringObject(
    id: 'birthday_cake',
    title: 'Birthday Cake',
    category: 'Treats',
    cardColor: const Color(0xFFFFEFF5),
    regions: [
      ColoringRegion(id: 'bg', label: 'Party Wall', path: ArtPath.rect(0, 0, 1000, 1000), drawOutline: false),
      ColoringRegion(id: 'plate', label: 'Cake Stand', path: ArtPath.oval(500, 845, 345, 54)),
      ColoringRegion(id: 'tier1', label: 'Bottom Tier', path: ArtPath.rrect(195, 625, 805, 825, 28)),
      ColoringRegion(id: 'frost1', label: 'Bottom Frosting', path: ArtPath.rrect(195, 625, 805, 685, 22)),
      ColoringRegion(id: 'tier2', label: 'Top Tier', path: ArtPath.rrect(285, 425, 715, 625, 28)),
      ColoringRegion(id: 'frost2', label: 'Top Frosting', path: ArtPath.rrect(285, 425, 715, 485, 22)),
      ColoringRegion(id: 'candle1', label: 'Candle 1', path: ArtPath.rrect(365, 275, 415, 425, 12)),
      ColoringRegion(id: 'candle2', label: 'Candle 2', path: ArtPath.rrect(475, 255, 525, 425, 12)),
      ColoringRegion(id: 'candle3', label: 'Candle 3', path: ArtPath.rrect(585, 275, 635, 425, 12)),
      ColoringRegion(id: 'flame1', label: 'Flame 1', path: ArtPath.teardrop(390, 185, 390, 265, 24)),
      ColoringRegion(id: 'flame2', label: 'Flame 2', path: ArtPath.teardrop(500, 165, 500, 245, 24)),
      ColoringRegion(id: 'flame3', label: 'Flame 3', path: ArtPath.teardrop(610, 185, 610, 265, 24)),
      ColoringRegion(id: 'dot1', label: 'Candy 1', path: ArtPath.circle(315, 755, 26)),
      ColoringRegion(id: 'dot2', label: 'Candy 2', path: ArtPath.circle(500, 755, 26)),
      ColoringRegion(id: 'dot3', label: 'Candy 3', path: ArtPath.circle(685, 755, 26)),
    ],
    detailLines: const [],
    previewPalette: const {
      'bg': Color(0xFFFFF8E8),
      'plate': Color(0xFF9BF6FF),
      'tier1': Color(0xFFFFC8DD),
      'frost1': Color(0xFFFFFFFF),
      'tier2': Color(0xFFFFE66D),
      'frost2': Color(0xFFFF6B9D),
      'candle1': Color(0xFF2E86FF),
      'candle2': Color(0xFF2ECC40),
      'candle3': Color(0xFFAF52DE),
      'flame1': Color(0xFFFF8C00),
      'flame2': Color(0xFFFFD60A),
      'flame3': Color(0xFFFF8C00),
      'dot1': Color(0xFFFF3B30),
      'dot2': Color(0xFF2E86FF),
      'dot3': Color(0xFF2ECC40),
    },
  );
}

ColoringObject _yummyCupcake() {
  return ColoringObject(
    id: 'cupcake',
    title: 'Yummy Cupcake',
    category: 'Treats',
    cardColor: const Color(0xFFFFEEF4),
    regions: [
      ColoringRegion(id: 'bg', label: 'Backdrop', path: ArtPath.rect(0, 0, 1000, 1000), drawOutline: false),
      ColoringRegion(id: 'star1', label: 'Sparkle 1', path: ArtPath.star(175, 245, 42, 18, points: 4)),
      ColoringRegion(id: 'star2', label: 'Sparkle 2', path: ArtPath.star(825, 245, 42, 18, points: 4)),
      ColoringRegion(id: 'cup', label: 'Cupcake Wrapper', path: ArtPath.polygon([const Offset(255, 555), const Offset(745, 555), const Offset(665, 885), const Offset(335, 885)])),
      ColoringRegion(id: 'stripe1', label: 'Wrapper Stripe 1', path: ArtPath.rrect(385, 555, 455, 885, 8)),
      ColoringRegion(id: 'stripe2', label: 'Wrapper Stripe 2', path: ArtPath.rrect(545, 555, 615, 885, 8)),
      ColoringRegion(id: 'swirl1', label: 'Bottom Icing', path: ArtPath.oval(500, 505, 265, 98)),
      ColoringRegion(id: 'swirl2', label: 'Middle Icing', path: ArtPath.oval(500, 385, 205, 86)),
      ColoringRegion(id: 'swirl3', label: 'Top Icing', path: ArtPath.oval(500, 285, 132, 68)),
      ColoringRegion(id: 'cherry', label: 'Cherry', path: ArtPath.circle(500, 185, 54)),
      ColoringRegion(id: 'sp1', label: 'Sprinkle 1', path: ArtPath.rotatedOval(375, 485, 26, 12, 0.4)),
      ColoringRegion(id: 'sp2', label: 'Sprinkle 2', path: ArtPath.rotatedOval(525, 495, 26, 12, -0.3)),
      ColoringRegion(id: 'sp3', label: 'Sprinkle 3', path: ArtPath.rotatedOval(625, 475, 26, 12, 0.5)),
      ColoringRegion(id: 'sp4', label: 'Sprinkle 4', path: ArtPath.rotatedOval(445, 375, 24, 11, -0.4)),
      ColoringRegion(id: 'sp5', label: 'Sprinkle 5', path: ArtPath.rotatedOval(575, 375, 24, 11, 0.35)),
    ],
    detailLines: [
      ColoringDetailLine(
        path: Path()
          ..moveTo(505, 132)
          ..quadraticBezierTo(535, 85, 578, 95),
        strokeWidth: 8.0,
      ),
    ],
    previewPalette: const {
      'bg': Color(0xFFFFF8F2),
      'star1': Color(0xFFFFD60A),
      'star2': Color(0xFF72EFDD),
      'cup': Color(0xFFFFB3BA),
      'stripe1': Color(0xFFBAE1FF),
      'stripe2': Color(0xFFBAE1FF),
      'swirl1': Color(0xFFFF6B9D),
      'swirl2': Color(0xFFFF9EBB),
      'swirl3': Color(0xFFFFC8DD),
      'cherry': Color(0xFFFF3B30),
      'sp1': Color(0xFFFFD60A),
      'sp2': Color(0xFF2ECC40),
      'sp3': Color(0xFF2E86FF),
      'sp4': Color(0xFFAF52DE),
      'sp5': Color(0xFFFF8C00),
    },
  );
}

ColoringObject _sweetWatermelon() {
  return ColoringObject(
    id: 'watermelon',
    title: 'Sweet Watermelon',
    category: 'Treats',
    cardColor: const Color(0xFFEAF9EE),
    regions: [
      ColoringRegion(id: 'bg', label: 'Picnic Cloth', path: ArtPath.rect(0, 0, 1000, 1000), drawOutline: false),
      ColoringRegion(id: 'rind', label: 'Green Rind', path: ArtPath.wedge(500, 355, 0, 405, 0.15, math.pi - 0.3)),
      ColoringRegion(id: 'pith', label: 'White Ring', path: ArtPath.wedge(500, 355, 0, 355, 0.15, math.pi - 0.3)),
      ColoringRegion(id: 'flesh', label: 'Juicy Slice', path: ArtPath.wedge(500, 355, 0, 322, 0.15, math.pi - 0.3)),
      ColoringRegion(id: 'seed1', label: 'Seed 1', path: ArtPath.teardrop(355, 455, 335, 515, 16)),
      ColoringRegion(id: 'seed2', label: 'Seed 2', path: ArtPath.teardrop(455, 495, 445, 560, 16)),
      ColoringRegion(id: 'seed3', label: 'Seed 3', path: ArtPath.teardrop(545, 495, 555, 560, 16)),
      ColoringRegion(id: 'seed4', label: 'Seed 4', path: ArtPath.teardrop(645, 455, 665, 515, 16)),
      ColoringRegion(id: 'seed5', label: 'Seed 5', path: ArtPath.teardrop(500, 415, 500, 475, 16)),
      ColoringRegion(id: 'star1', label: 'Sparkle 1', path: ArtPath.star(195, 225, 44, 18, points: 4)),
      ColoringRegion(id: 'star2', label: 'Sparkle 2', path: ArtPath.star(805, 225, 44, 18, points: 4)),
    ],
    detailLines: [
      ColoringDetailLine(path: ArtPath.circle(445, 590, 13), fill: true),
      ColoringDetailLine(path: ArtPath.circle(555, 590, 13), fill: true),
      ColoringDetailLine(path: ArtPath.smile(500, 610, 32, 18), strokeWidth: 7.0),
    ],
    previewPalette: const {
      'bg': Color(0xFFFFF8E8),
      'rind': Color(0xFF2ECC40),
      'pith': Color(0xFFFFFFFF),
      'flesh': Color(0xFFFF4D6D),
      'seed1': Color(0xFF2B2D42),
      'seed2': Color(0xFF2B2D42),
      'seed3': Color(0xFF2B2D42),
      'seed4': Color(0xFF2B2D42),
      'seed5': Color(0xFF2B2D42),
      'star1': Color(0xFFFFD60A),
      'star2': Color(0xFFFFD60A),
    },
  );
}

ColoringObject _donutParty() {
  final sprinkles = <ColoringRegion>[];
  for (var i = 0; i < 8; i++) {
    final a = i * (2 * math.pi / 8);
    sprinkles.add(
      ColoringRegion(
        id: 'dsp_$i',
        label: 'Sprinkle ${i + 1}',
        path: ArtPath.rotatedRRect(
          500 + math.cos(a) * 225,
          500 + math.sin(a) * 225,
          52,
          20,
          10,
          a + 0.6,
        ),
      ),
    );
  }
  return ColoringObject(
    id: 'donut',
    title: 'Donut Party',
    category: 'Treats',
    cardColor: const Color(0xFFFFF0F7),
    regions: [
      ColoringRegion(id: 'bg', label: 'Tablecloth', path: ArtPath.rect(0, 0, 1000, 1000), drawOutline: false),
      ColoringRegion(id: 'dough', label: 'Donut Ring', path: ArtPath.circle(500, 500, 345)),
      ColoringRegion(id: 'icing', label: 'Sweet Icing', path: ArtPath.star(500, 500, 315, 275, points: 10)),
      ...sprinkles,
      ColoringRegion(id: 'hole', label: 'Donut Hole', path: ArtPath.circle(500, 500, 118)),
    ],
    detailLines: const [],
    previewPalette: const {
      'bg': Color(0xFFE8FAFF),
      'dough': Color(0xFFE6B17E),
      'icing': Color(0xFFFF6B9D),
      'hole': Color(0xFFE8FAFF),
      'dsp_0': Color(0xFFFFD60A),
      'dsp_1': Color(0xFF2E86FF),
      'dsp_2': Color(0xFF2ECC40),
      'dsp_3': Color(0xFFFFFFFF),
      'dsp_4': Color(0xFFFFD60A),
      'dsp_5': Color(0xFF2E86FF),
      'dsp_6': Color(0xFF2ECC40),
      'dsp_7': Color(0xFFFFFFFF),
    },
  );
}

ColoringObject _fruitBasket() {
  return ColoringObject(
    id: 'fruit_basket',
    title: 'Fruit Basket',
    category: 'Treats',
    cardColor: const Color(0xFFFFF6E4),
    regions: [
      ColoringRegion(id: 'bg', label: 'Kitchen', path: ArtPath.rect(0, 0, 1000, 1000), drawOutline: false),
      ColoringRegion(id: 'table', label: 'Table', path: ArtPath.rect(0, 775, 1000, 1000)),
      ColoringRegion(id: 'pineapple', label: 'Pineapple', path: ArtPath.oval(500, 415, 115, 145)),
      ColoringRegion(id: 'crown1', label: 'Leaf 1', path: ArtPath.leaf(500, 275, 425, 145, 28)),
      ColoringRegion(id: 'crown2', label: 'Leaf 2', path: ArtPath.leaf(500, 275, 500, 125, 28)),
      ColoringRegion(id: 'crown3', label: 'Leaf 3', path: ArtPath.leaf(500, 275, 575, 145, 28)),
      ColoringRegion(id: 'apple', label: 'Apple', path: ArtPath.circle(325, 495, 86)),
      ColoringRegion(id: 'orange', label: 'Orange', path: ArtPath.circle(675, 495, 86)),
      ColoringRegion(id: 'grape1', label: 'Grape 1', path: ArtPath.circle(235, 585, 38)),
      ColoringRegion(id: 'grape2', label: 'Grape 2', path: ArtPath.circle(295, 615, 38)),
      ColoringRegion(id: 'grape3', label: 'Grape 3', path: ArtPath.circle(255, 655, 38)),
      ColoringRegion(id: 'basket', label: 'Woven Basket', path: ArtPath.polygon([const Offset(185, 565), const Offset(815, 565), const Offset(725, 845), const Offset(275, 845)])),
      ColoringRegion(id: 'rim', label: 'Basket Rim', path: ArtPath.rrect(160, 535, 840, 588, 26)),
      ColoringRegion(id: 'band', label: 'Basket Ribbon', path: ArtPath.polygon([const Offset(215, 665), const Offset(785, 665), const Offset(760, 735), const Offset(240, 735)])),
    ],
    detailLines: const [],
    previewPalette: const {
      'bg': Color(0xFFFFFBF2),
      'table': Color(0xFFFFE5D9),
      'pineapple': Color(0xFFFFD60A),
      'crown1': Color(0xFF2ECC40),
      'crown2': Color(0xFF52B788),
      'crown3': Color(0xFF2ECC40),
      'apple': Color(0xFFFF3B30),
      'orange': Color(0xFFFF8C00),
      'grape1': Color(0xFFAF52DE),
      'grape2': Color(0xFFAF52DE),
      'grape3': Color(0xFFAF52DE),
      'basket': Color(0xFFE6B17E),
      'rim': Color(0xFFC68B59),
      'band': Color(0xFFFF595E),
    },
  );
}

ColoringObject _flowerMandala() {
  final outerPetals = <ColoringRegion>[];
  final innerPetals = <ColoringRegion>[];
  final dots = <ColoringRegion>[];
  for (var i = 0; i < 8; i++) {
    final a = i * (math.pi / 4);
    outerPetals.add(
      ColoringRegion(
        id: 'm_out_$i',
        label: 'Outer Petal ${i + 1}',
        path: ArtPath.rotatedOval(
          500 + math.cos(a) * 295,
          500 + math.sin(a) * 295,
          135,
          68,
          a,
        ),
      ),
    );
    final a2 = a + math.pi / 8;
    innerPetals.add(
      ColoringRegion(
        id: 'm_in_$i',
        label: 'Inner Petal ${i + 1}',
        path: ArtPath.rotatedOval(
          500 + math.cos(a2) * 185,
          500 + math.sin(a2) * 185,
          92,
          44,
          a2,
        ),
      ),
    );
    dots.add(
      ColoringRegion(
        id: 'm_dot_$i',
        label: 'Jewel ${i + 1}',
        path: ArtPath.circle(
          500 + math.cos(a) * 335,
          500 + math.sin(a) * 335,
          28,
        ),
      ),
    );
  }
  return ColoringObject(
    id: 'flower_mandala',
    title: 'Flower Mandala',
    category: 'Patterns',
    cardColor: const Color(0xFFF3ECFF),
    regions: [
      ColoringRegion(id: 'bg', label: 'Canvas', path: ArtPath.rect(0, 0, 1000, 1000), drawOutline: false),
      ColoringRegion(id: 'ring', label: 'Outer Ring', path: ArtPath.circle(500, 500, 445)),
      ...outerPetals,
      ...innerPetals,
      ...dots,
      ColoringRegion(id: 'mid_ring', label: 'Inner Ring', path: ArtPath.circle(500, 500, 128)),
      ColoringRegion(id: 'center', label: 'Center Star', path: ArtPath.star(500, 500, 96, 48, points: 8)),
    ],
    detailLines: const [],
    previewPalette: const {
      'bg': Color(0xFFFFFBF2),
      'ring': Color(0xFFF3EBFF),
      'mid_ring': Color(0xFFFFD60A),
      'center': Color(0xFFFF595E),
      'm_out_0': Color(0xFFFF5E99),
      'm_out_1': Color(0xFFFF8C00),
      'm_out_2': Color(0xFFFFD60A),
      'm_out_3': Color(0xFF2ECC40),
      'm_out_4': Color(0xFF00C2CB),
      'm_out_5': Color(0xFF2E86FF),
      'm_out_6': Color(0xFFAF52DE),
      'm_out_7': Color(0xFFFF4D94),
      'm_in_0': Color(0xFF9BF6FF),
      'm_in_1': Color(0xFFFFC8DD),
      'm_in_2': Color(0xFF9BF6FF),
      'm_in_3': Color(0xFFFFC8DD),
      'm_in_4': Color(0xFF9BF6FF),
      'm_in_5': Color(0xFFFFC8DD),
      'm_in_6': Color(0xFF9BF6FF),
      'm_in_7': Color(0xFFFFC8DD),
      'm_dot_0': Color(0xFFFFFFFF),
      'm_dot_1': Color(0xFFFFFFFF),
      'm_dot_2': Color(0xFFFFFFFF),
      'm_dot_3': Color(0xFFFFFFFF),
      'm_dot_4': Color(0xFFFFFFFF),
      'm_dot_5': Color(0xFFFFFFFF),
      'm_dot_6': Color(0xFFFFFFFF),
      'm_dot_7': Color(0xFFFFFFFF),
    },
  );
}

ColoringObject _starburstKaleidoscope() {
  final wedges = <ColoringRegion>[];
  for (var i = 0; i < 12; i++) {
    final a = i * (2 * math.pi / 12);
    wedges.add(
      ColoringRegion(
        id: 'kw_$i',
        label: 'Ray ${i + 1}',
        path: ArtPath.wedge(500, 500, 145, 435, a, 2 * math.pi / 12),
      ),
    );
  }
  return ColoringObject(
    id: 'kaleidoscope',
    title: 'Star Kaleidoscope',
    category: 'Patterns',
    cardColor: const Color(0xFFFFF5E6),
    regions: [
      ColoringRegion(id: 'bg', label: 'Backdrop', path: ArtPath.rect(0, 0, 1000, 1000), drawOutline: false),
      ...wedges,
      ColoringRegion(id: 'star_outer', label: 'Big Star', path: ArtPath.star(500, 500, 315, 165, points: 6)),
      ColoringRegion(id: 'star_inner', label: 'Inner Star', path: ArtPath.star(500, 500, 165, 85, points: 6, rotation: 0)),
      ColoringRegion(id: 'hub', label: 'Center Gem', path: ArtPath.circle(500, 500, 62)),
    ],
    detailLines: const [],
    previewPalette: const {
      'bg': Color(0xFFFFFBF2),
      'kw_0': Color(0xFFFF595E),
      'kw_1': Color(0xFFFF8C00),
      'kw_2': Color(0xFFFFD60A),
      'kw_3': Color(0xFF7ED957),
      'kw_4': Color(0xFF2ECC40),
      'kw_5': Color(0xFF00C2CB),
      'kw_6': Color(0xFF2E86FF),
      'kw_7': Color(0xFF5E5CE6),
      'kw_8': Color(0xFFAF52DE),
      'kw_9': Color(0xFFFF4D94),
      'kw_10': Color(0xFFFF8FAB),
      'kw_11': Color(0xFFFFCA3A),
      'star_outer': Color(0xFFFFFFFF),
      'star_inner': Color(0xFFFFD60A),
      'hub': Color(0xFF2E86FF),
    },
  );
}

ColoringObject _heartGardenPattern() {
  final hearts = <ColoringRegion>[];
  for (var i = 0; i < 6; i++) {
    final a = i * (math.pi / 3);
    hearts.add(
      ColoringRegion(
        id: 'h_$i',
        label: 'Heart ${i + 1}',
        path: ArtPath.heart(
          500 + math.cos(a) * 275,
          500 + math.sin(a) * 275,
          105,
        ),
      ),
    );
  }
  return ColoringObject(
    id: 'heart_garden',
    title: 'Heart Garden',
    category: 'Patterns',
    cardColor: const Color(0xFFFFECF2),
    regions: [
      ColoringRegion(id: 'bg', label: 'Backdrop', path: ArtPath.rect(0, 0, 1000, 1000), drawOutline: false),
      ColoringRegion(id: 'frame', label: 'Circle Frame', path: ArtPath.circle(500, 500, 445)),
      ...hearts,
      ColoringRegion(id: 'big_heart', label: 'Center Heart', path: ArtPath.heart(500, 515, 165)),
      ColoringRegion(id: 'mini_heart', label: 'Mini Heart', path: ArtPath.heart(500, 515, 76)),
    ],
    detailLines: const [],
    previewPalette: const {
      'bg': Color(0xFFFFF5FA),
      'frame': Color(0xFFFFE5EC),
      'h_0': Color(0xFFFF4D94),
      'h_1': Color(0xFFFF8C00),
      'h_2': Color(0xFFFFD60A),
      'h_3': Color(0xFF2ECC40),
      'h_4': Color(0xFF4CC9F0),
      'h_5': Color(0xFFAF52DE),
      'big_heart': Color(0xFFFF3B30),
      'mini_heart': Color(0xFFFFD60A),
    },
  );
}

ColoringObject _geometricGems() {
  final tiles = <ColoringRegion>[];
  const cols = 3;
  const rows = 3;
  const pad = 110.0;
  const cell = (1000.0 - pad * 2) / 3;
  for (var r = 0; r < rows; r++) {
    for (var c = 0; c < cols; c++) {
      final cx = pad + c * cell + cell / 2;
      final cy = pad + r * cell + cell / 2;
      tiles.add(
        ColoringRegion(
          id: 'gem_${r}_$c',
          label: 'Crystal ${r * 3 + c + 1}',
          path: ArtPath.regularPolygon(cx, cy, cell * 0.44, (r + c).isEven ? 6 : 8),
        ),
      );
      tiles.add(
        ColoringRegion(
          id: 'core_${r}_$c',
          label: 'Jewel ${r * 3 + c + 1}',
          path: ArtPath.circle(cx, cy, cell * 0.18),
        ),
      );
    }
  }
  return ColoringObject(
    id: 'geometric_gems',
    title: 'Crystal Mosaic',
    category: 'Patterns',
    cardColor: const Color(0xFFE9F4FF),
    regions: [
      ColoringRegion(id: 'bg', label: 'Mosaic Base', path: ArtPath.rect(0, 0, 1000, 1000), drawOutline: false),
      ...tiles,
    ],
    detailLines: const [],
    previewPalette: const {
      'bg': Color(0xFFF3F6FF),
      'gem_0_0': Color(0xFFFF595E),
      'gem_0_1': Color(0xFFFF8C00),
      'gem_0_2': Color(0xFFFFD60A),
      'gem_1_0': Color(0xFF2ECC40),
      'gem_1_1': Color(0xFF00C2CB),
      'gem_1_2': Color(0xFF2E86FF),
      'gem_2_0': Color(0xFFAF52DE),
      'gem_2_1': Color(0xFFFF4D94),
      'gem_2_2': Color(0xFF7ED957),
      'core_0_0': Color(0xFFFFF3B0),
      'core_0_1': Color(0xFFFFFFFF),
      'core_0_2': Color(0xFFFF595E),
      'core_1_0': Color(0xFFFFD60A),
      'core_1_1': Color(0xFFFF4D94),
      'core_1_2': Color(0xFFFFD60A),
      'core_2_0': Color(0xFF9BF6FF),
      'core_2_1': Color(0xFFFFD60A),
      'core_2_2': Color(0xFFFFFFFF),
    },
  );
}

ColoringObject _stainedGlassSun() {
  final rays = <ColoringRegion>[];
  for (var i = 0; i < 12; i++) {
    final a = i * (2 * math.pi / 12);
    final aNext = (i + 1) * (2 * math.pi / 12);
    final aMid = (a + aNext) / 2;
    rays.add(
      ColoringRegion(
        id: 'sray_$i',
        label: 'Sun Ray ${i + 1}',
        path: ArtPath.polygon([
          Offset(500 + math.cos(a) * 225, 500 + math.sin(a) * 225),
          Offset(500 + math.cos(aMid) * 435, 500 + math.sin(aMid) * 435),
          Offset(500 + math.cos(aNext) * 225, 500 + math.sin(aNext) * 225),
        ]),
      ),
    );
  }
  return ColoringObject(
    id: 'stained_sun',
    title: 'Sunburst Mandala',
    category: 'Patterns',
    cardColor: const Color(0xFFFFF9DF),
    regions: [
      ColoringRegion(id: 'bg', label: 'Sky Glass', path: ArtPath.rect(0, 0, 1000, 1000), drawOutline: false),
      ...rays,
      ColoringRegion(id: 'sun_ring', label: 'Sun Halo', path: ArtPath.circle(500, 500, 232)),
      ColoringRegion(id: 'sun_face', label: 'Sun Face', path: ArtPath.circle(500, 500, 168)),
      ColoringRegion(id: 'cheek_l', label: 'Left Cheek', path: ArtPath.circle(415, 535, 28)),
      ColoringRegion(id: 'cheek_r', label: 'Right Cheek', path: ArtPath.circle(585, 535, 28)),
    ],
    detailLines: [
      ColoringDetailLine(path: ArtPath.circle(445, 472, 16), fill: true),
      ColoringDetailLine(path: ArtPath.circle(555, 472, 16), fill: true),
      ColoringDetailLine(path: ArtPath.smile(500, 535, 46, 28), strokeWidth: 7.5),
    ],
    previewPalette: const {
      'bg': Color(0xFFCAE9FF),
      'sun_ring': Color(0xFFFF8C00),
      'sun_face': Color(0xFFFFD60A),
      'cheek_l': Color(0xFFFF9EBB),
      'cheek_r': Color(0xFFFF9EBB),
      'sray_0': Color(0xFFFF595E),
      'sray_1': Color(0xFFFFD60A),
      'sray_2': Color(0xFFFF8C00),
      'sray_3': Color(0xFFFFD60A),
      'sray_4': Color(0xFFFF595E),
      'sray_5': Color(0xFFFFD60A),
      'sray_6': Color(0xFFFF8C00),
      'sray_7': Color(0xFFFFD60A),
      'sray_8': Color(0xFFFF595E),
      'sray_9': Color(0xFFFFD60A),
      'sray_10': Color(0xFFFF8C00),
      'sray_11': Color(0xFFFFD60A),
    },
  );
}
