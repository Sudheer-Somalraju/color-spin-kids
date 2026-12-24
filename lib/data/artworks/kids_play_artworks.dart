import 'dart:math' as math;
import 'package:material_ui/material_ui.dart';

import '../../domain/models/coloring_object.dart';
import 'artwork_path_helpers.dart';

/// 8 joyful Kids & Play scenes for children to color!
List<ColoringObject> buildKidsPlayArtworks() {
  return [
    _sandcastleBeach(),
    _kidsBicycle(),
    _hotAirBalloon(),
    _paperBoatStream(),
    _cozyTreehouse(),
    _balloonsPinwheel(),
    _happySnowman(),
    _campingTent(),
  ];
}

ColoringObject _sandcastleBeach() {
  return ColoringObject(
    id: 'sandcastle',
    title: 'Beach Sandcastle',
    category: 'Kids & Play',
    cardColor: const Color(0xFFFFF6DE),
    regions: [
      ColoringRegion(id: 'bg', label: 'Sky', path: ArtPath.rect(0, 0, 1000, 1000), drawOutline: false),
      ColoringRegion(id: 'sun', label: 'Sun', path: ArtPath.circle(845, 138, 62)),
      ColoringRegion(id: 'sea', label: 'Ocean', path: ArtPath.wave(555, 28, crests: 4)),
      ColoringRegion(id: 'beach', label: 'Sand', path: ArtPath.hill(665, 500, 625, 670)),
      ColoringRegion(id: 'wall', label: 'Castle Base', path: ArtPath.rrect(275, 520, 725, 765, 16)),
      ColoringRegion(id: 'tower_l', label: 'Left Tower', path: ArtPath.rrect(215, 385, 345, 765, 16)),
      ColoringRegion(id: 'tower_r', label: 'Right Tower', path: ArtPath.rrect(655, 385, 785, 765, 16)),
      ColoringRegion(id: 'tower_c', label: 'Middle Tower', path: ArtPath.rrect(418, 290, 582, 540, 16)),
      ColoringRegion(id: 'roof_l', label: 'Left Top', path: ArtPath.polygon([const Offset(205, 385), const Offset(280, 285), const Offset(355, 385)])),
      ColoringRegion(id: 'roof_c', label: 'Center Top', path: ArtPath.polygon([const Offset(405, 290), const Offset(500, 175), const Offset(595, 290)])),
      ColoringRegion(id: 'roof_r', label: 'Right Top', path: ArtPath.polygon([const Offset(645, 385), const Offset(720, 285), const Offset(795, 385)])),
      ColoringRegion(id: 'flag', label: 'Flag', path: ArtPath.polygon([const Offset(500, 118), const Offset(585, 145), const Offset(500, 172)])),
      ColoringRegion(id: 'door', label: 'Arch Door', path: ArtPath.arch(445, 555, 610, 765)),
      ColoringRegion(id: 'bucket', label: 'Beach Bucket', path: ArtPath.polygon([const Offset(115, 745), const Offset(225, 745), const Offset(205, 868), const Offset(135, 868)])),
      ColoringRegion(id: 'ball', label: 'Beach Ball', path: ArtPath.circle(855, 815, 68)),
    ],
    detailLines: [
      ColoringDetailLine(path: ArtPath.sunRays(845, 138, 74, 100), strokeWidth: 6.5),
      ColoringDetailLine(
        path: Path()
          ..moveTo(500, 118)
          ..lineTo(500, 180),
        strokeWidth: 7.0,
      ),
    ],
    previewPalette: const {
      'bg': Color(0xFFCAE9FF),
      'sun': Color(0xFFFFD60A),
      'sea': Color(0xFF4CC9F0),
      'beach': Color(0xFFFFE6A7),
      'wall': Color(0xFFE6B17E),
      'tower_l': Color(0xFFF4C089),
      'tower_r': Color(0xFFF4C089),
      'tower_c': Color(0xFFE6B17E),
      'roof_l': Color(0xFFFF8C00),
      'roof_c': Color(0xFFFF595E),
      'roof_r': Color(0xFFFF8C00),
      'flag': Color(0xFF2E86FF),
      'door': Color(0xFF9C6644),
      'bucket': Color(0xFFFF4D94),
      'ball': Color(0xFF2ECC40),
    },
  );
}

ColoringObject _kidsBicycle() {
  return ColoringObject(
    id: 'bicycle',
    title: 'Fun Bicycle',
    category: 'Kids & Play',
    cardColor: const Color(0xFFEBF5FF),
    regions: [
      ColoringRegion(id: 'bg', label: 'Sky', path: ArtPath.rect(0, 0, 1000, 1000), drawOutline: false),
      ColoringRegion(id: 'sun', label: 'Sun', path: ArtPath.circle(155, 145, 58)),
      ColoringRegion(id: 'road', label: 'Park Path', path: ArtPath.rect(0, 770, 1000, 1000)),
      ColoringRegion(id: 'wheel_l', label: 'Back Tire', path: ArtPath.circle(265, 665, 145)),
      ColoringRegion(id: 'rim_l', label: 'Back Wheel', path: ArtPath.circle(265, 665, 98)),
      ColoringRegion(id: 'wheel_r', label: 'Front Tire', path: ArtPath.circle(735, 665, 145)),
      ColoringRegion(id: 'rim_r', label: 'Front Wheel', path: ArtPath.circle(735, 665, 98)),
      ColoringRegion(id: 'frame', label: 'Bike Frame', path: ArtPath.polygon([const Offset(265, 665), const Offset(415, 455), const Offset(655, 455), const Offset(510, 665)])),
      ColoringRegion(id: 'seat', label: 'Seat', path: ArtPath.rrect(350, 385, 468, 425, 18)),
      ColoringRegion(id: 'basket', label: 'Front Basket', path: ArtPath.polygon([const Offset(715, 365), const Offset(855, 365), const Offset(832, 485), const Offset(735, 485)])),
      ColoringRegion(id: 'flower1', label: 'Basket Flower 1', path: ArtPath.circle(762, 345, 28)),
      ColoringRegion(id: 'flower2', label: 'Basket Flower 2', path: ArtPath.circle(812, 345, 28)),
      ColoringRegion(id: 'bell', label: 'Bike Bell', path: ArtPath.circle(655, 365, 24)),
      ColoringRegion(id: 'pedal', label: 'Pedal Hub', path: ArtPath.circle(510, 665, 36)),
    ],
    detailLines: [
      ColoringDetailLine(
        path: Path()
          ..moveTo(735, 665)
          ..lineTo(645, 375)
          ..lineTo(595, 368)
          ..moveTo(415, 455)
          ..lineTo(405, 425),
        strokeWidth: 12.0,
      ),
    ],
    previewPalette: const {
      'bg': Color(0xFFD8F3FF),
      'sun': Color(0xFFFFD60A),
      'road': Color(0xFF95D5B2),
      'wheel_l': Color(0xFF2B2D42),
      'wheel_r': Color(0xFF2B2D42),
      'rim_l': Color(0xFFFFF3B0),
      'rim_r': Color(0xFFFFF3B0),
      'frame': Color(0xFFFF595E),
      'seat': Color(0xFF8D5524),
      'basket': Color(0xFFE6B17E),
      'flower1': Color(0xFFFF6B9D),
      'flower2': Color(0xFFFFD60A),
      'bell': Color(0xFF2E86FF),
      'pedal': Color(0xFFFFD60A),
    },
  );
}

ColoringObject _hotAirBalloon() {
  return ColoringObject(
    id: 'hot_air_balloon',
    title: 'Hot Air Balloon',
    category: 'Kids & Play',
    cardColor: const Color(0xFFFFEFF7),
    regions: [
      ColoringRegion(id: 'bg', label: 'Sky', path: ArtPath.rect(0, 0, 1000, 1000), drawOutline: false),
      ColoringRegion(id: 'cloud1', label: 'Left Cloud', path: ArtPath.cloud(175, 225, 0.85)),
      ColoringRegion(id: 'cloud2', label: 'Right Cloud', path: ArtPath.cloud(830, 395, 0.85)),
      ColoringRegion(id: 'cloud3', label: 'Bottom Cloud', path: ArtPath.cloud(200, 775, 0.92)),
      ColoringRegion(id: 'balloon', label: 'Balloon Outer', path: ArtPath.oval(500, 395, 255, 285)),
      ColoringRegion(id: 'stripe_mid', label: 'Center Stripe', path: ArtPath.oval(500, 395, 115, 282)),
      ColoringRegion(id: 'band', label: 'Zigzag Band', path: ArtPath.rrect(256, 365, 744, 445, 20)),
      ColoringRegion(id: 'star1', label: 'Balloon Star 1', path: ArtPath.star(375, 405, 30, 14)),
      ColoringRegion(id: 'star2', label: 'Balloon Star 2', path: ArtPath.star(500, 405, 34, 15)),
      ColoringRegion(id: 'star3', label: 'Balloon Star 3', path: ArtPath.star(625, 405, 30, 14)),
      ColoringRegion(id: 'collar', label: 'Balloon Rim', path: ArtPath.rrect(418, 662, 582, 706, 16)),
      ColoringRegion(id: 'basket', label: 'Wicker Basket', path: ArtPath.rrect(415, 775, 585, 895, 20)),
      ColoringRegion(id: 'basket_rim', label: 'Basket Rim', path: ArtPath.rrect(402, 755, 598, 790, 14)),
    ],
    detailLines: [
      ColoringDetailLine(
        path: Path()
          ..moveTo(438, 706)
          ..lineTo(432, 755)
          ..moveTo(562, 706)
          ..lineTo(568, 755),
        strokeWidth: 7.5,
      ),
    ],
    previewPalette: const {
      'bg': Color(0xFFCAE9FF),
      'cloud1': Color(0xFFFFFFFF),
      'cloud2': Color(0xFFFFFFFF),
      'cloud3': Color(0xFFFFFFFF),
      'balloon': Color(0xFFFF595E),
      'stripe_mid': Color(0xFFFFD60A),
      'band': Color(0xFF2E86FF),
      'star1': Color(0xFFFFFFFF),
      'star2': Color(0xFFFFD60A),
      'star3': Color(0xFFFFFFFF),
      'collar': Color(0xFFAF52DE),
      'basket': Color(0xFFE6B17E),
      'basket_rim': Color(0xFFC68B59),
    },
  );
}

ColoringObject _paperBoatStream() {
  return ColoringObject(
    id: 'paper_boat',
    title: 'Paper Boat',
    category: 'Kids & Play',
    cardColor: const Color(0xFFE6F8FF),
    regions: [
      ColoringRegion(id: 'bg', label: 'Sky', path: ArtPath.rect(0, 0, 1000, 1000), drawOutline: false),
      ColoringRegion(id: 'sun', label: 'Sun', path: ArtPath.circle(835, 148, 64)),
      ColoringRegion(id: 'cloud', label: 'Cloud', path: ArtPath.cloud(235, 165, 0.85)),
      ColoringRegion(id: 'sail_l', label: 'Left Sail Fold', path: ArtPath.polygon([const Offset(500, 210), const Offset(315, 545), const Offset(500, 545)])),
      ColoringRegion(id: 'sail_r', label: 'Right Sail Fold', path: ArtPath.polygon([const Offset(500, 210), const Offset(685, 545), const Offset(500, 545)])),
      ColoringRegion(id: 'hull_l', label: 'Left Boat Fold', path: ArtPath.polygon([const Offset(145, 535), const Offset(500, 545), const Offset(500, 725), const Offset(255, 725)])),
      ColoringRegion(id: 'hull_r', label: 'Right Boat Fold', path: ArtPath.polygon([const Offset(855, 535), const Offset(500, 545), const Offset(500, 725), const Offset(745, 725)])),
      ColoringRegion(id: 'stream1', label: 'Sparkle Stream', path: ArtPath.wave(695, 42, crests: 4)),
      ColoringRegion(id: 'stream2', label: 'Front Ripple', path: ArtPath.wave(815, 46, crests: 3)),
      ColoringRegion(id: 'fish', label: 'Happy Fish', path: ArtPath.oval(245, 865, 58, 30)),
      ColoringRegion(id: 'fish_tail', label: 'Fish Tail', path: ArtPath.polygon([const Offset(188, 865), const Offset(142, 835), const Offset(142, 895)])),
    ],
    detailLines: [
      ColoringDetailLine(path: ArtPath.sunRays(835, 148, 76, 104), strokeWidth: 7.0),
      ColoringDetailLine(path: ArtPath.circle(272, 858, 6), fill: true),
    ],
    previewPalette: const {
      'bg': Color(0xFFD8F3FF),
      'sun': Color(0xFFFFD60A),
      'cloud': Color(0xFFFFFFFF),
      'sail_l': Color(0xFFFFFFFF),
      'sail_r': Color(0xFFFFF3E2),
      'hull_l': Color(0xFFFFC8DD),
      'hull_r': Color(0xFFFFB3BA),
      'stream1': Color(0xFF4CC9F0),
      'stream2': Color(0xFF2E86FF),
      'fish': Color(0xFFFF8C00),
      'fish_tail': Color(0xFFFFD60A),
    },
  );
}

ColoringObject _cozyTreehouse() {
  return ColoringObject(
    id: 'treehouse',
    title: 'Cozy Treehouse',
    category: 'Kids & Play',
    cardColor: const Color(0xFFEDF9EA),
    regions: [
      ColoringRegion(id: 'bg', label: 'Sky', path: ArtPath.rect(0, 0, 1000, 1000), drawOutline: false),
      ColoringRegion(id: 'sun', label: 'Sun', path: ArtPath.circle(135, 130, 58)),
      ColoringRegion(id: 'grass', label: 'Yard', path: ArtPath.hill(795, 500, 755, 795)),
      ColoringRegion(id: 'trunk', label: 'Tree Trunk', path: ArtPath.rrect(418, 495, 582, 835, 22)),
      ColoringRegion(id: 'leaf_l', label: 'Left Leaves', path: ArtPath.circle(265, 365, 155)),
      ColoringRegion(id: 'leaf_r', label: 'Right Leaves', path: ArtPath.circle(735, 365, 155)),
      ColoringRegion(id: 'leaf_t', label: 'Top Leaves', path: ArtPath.circle(500, 215, 175)),
      ColoringRegion(id: 'platform', label: 'Deck Floor', path: ArtPath.rrect(285, 505, 715, 548, 16)),
      ColoringRegion(id: 'house', label: 'Treehouse Wall', path: ArtPath.rrect(345, 318, 655, 512, 16)),
      ColoringRegion(id: 'roof', label: 'Roof', path: ArtPath.polygon([const Offset(305, 330), const Offset(500, 195), const Offset(695, 330)])),
      ColoringRegion(id: 'door', label: 'Little Door', path: ArtPath.arch(458, 542, 395, 512)),
      ColoringRegion(id: 'win_l', label: 'Left Window', path: ArtPath.circle(402, 412, 32)),
      ColoringRegion(id: 'win_r', label: 'Right Window', path: ArtPath.circle(598, 412, 32)),
      ColoringRegion(id: 'flag', label: 'Club Flag', path: ArtPath.polygon([const Offset(500, 130), const Offset(585, 155), const Offset(500, 180)])),
    ],
    detailLines: [
      // Rope ladder rungs
      ColoringDetailLine(
        path: Path()
          ..moveTo(615, 548)
          ..lineTo(615, 815)
          ..moveTo(680, 548)
          ..lineTo(680, 815)
          ..moveTo(615, 600)
          ..lineTo(680, 600)
          ..moveTo(615, 655)
          ..lineTo(680, 655)
          ..moveTo(615, 710)
          ..lineTo(680, 710)
          ..moveTo(615, 765)
          ..lineTo(680, 765),
        strokeWidth: 7.0,
      ),
    ],
    previewPalette: const {
      'bg': Color(0xFFCAE9FF),
      'sun': Color(0xFFFFD60A),
      'grass': Color(0xFF7ED957),
      'trunk': Color(0xFF8D5524),
      'leaf_l': Color(0xFF2ECC40),
      'leaf_r': Color(0xFF2ECC40),
      'leaf_t': Color(0xFF52B788),
      'platform': Color(0xFFC68B59),
      'house': Color(0xFFFFE5B4),
      'roof': Color(0xFFFF595E),
      'door': Color(0xFF2E86FF),
      'win_l': Color(0xFFFFD60A),
      'win_r': Color(0xFFFFD60A),
      'flag': Color(0xFFAF52DE),
    },
  );
}

ColoringObject _balloonsPinwheel() {
  final blades = <ColoringRegion>[];
  for (var i = 0; i < 4; i++) {
    final a = i * (math.pi / 2);
    blades.add(
      ColoringRegion(
        id: 'blade_$i',
        label: 'Pinwheel Blade ${i + 1}',
        path: ArtPath.wedge(695, 540, 18, 138, a, math.pi / 2.2),
      ),
    );
  }
  return ColoringObject(
    id: 'balloons_pinwheel',
    title: 'Balloons & Pinwheel',
    category: 'Kids & Play',
    cardColor: const Color(0xFFFFF0F8),
    regions: [
      ColoringRegion(id: 'bg', label: 'Party Sky', path: ArtPath.rect(0, 0, 1000, 1000), drawOutline: false),
      ColoringRegion(id: 'b1', label: 'Balloon 1', path: ArtPath.oval(255, 310, 105, 132)),
      ColoringRegion(id: 'b2', label: 'Balloon 2', path: ArtPath.oval(425, 255, 108, 136)),
      ColoringRegion(id: 'b3', label: 'Balloon 3', path: ArtPath.oval(360, 445, 96, 122)),
      ColoringRegion(id: 'b_star', label: 'Star Balloon', path: ArtPath.star(195, 505, 86, 42)),
      ColoringRegion(id: 'stick', label: 'Pinwheel Stick', path: ArtPath.rrect(682, 540, 708, 895, 10)),
      ...blades,
      ColoringRegion(id: 'hub', label: 'Pinwheel Center', path: ArtPath.circle(695, 540, 32)),
      ColoringRegion(id: 'conf1', label: 'Sparkle 1', path: ArtPath.star(765, 210, 38, 16, points: 4)),
      ColoringRegion(id: 'conf2', label: 'Sparkle 2', path: ArtPath.star(845, 330, 32, 14, points: 4)),
    ],
    detailLines: [
      ColoringDetailLine(
        path: Path()
          ..moveTo(255, 442)
          ..quadraticBezierTo(285, 665, 375, 865)
          ..moveTo(425, 392)
          ..quadraticBezierTo(445, 625, 375, 865)
          ..moveTo(360, 568)
          ..lineTo(375, 865)
          ..moveTo(195, 588)
          ..quadraticBezierTo(265, 735, 375, 865),
        strokeWidth: 6.5,
      ),
    ],
    previewPalette: const {
      'bg': Color(0xFFFFF8E8),
      'b1': Color(0xFFFF595E),
      'b2': Color(0xFF2E86FF),
      'b3': Color(0xFF2ECC40),
      'b_star': Color(0xFFFFD60A),
      'stick': Color(0xFFC68B59),
      'blade_0': Color(0xFFFF4D94),
      'blade_1': Color(0xFFFFD60A),
      'blade_2': Color(0xFF00C2CB),
      'blade_3': Color(0xFFAF52DE),
      'hub': Color(0xFFFFFFFF),
      'conf1': Color(0xFFFF8C00),
      'conf2': Color(0xFF4CC9F0),
    },
  );
}

ColoringObject _happySnowman() {
  return ColoringObject(
    id: 'snowman',
    title: 'Happy Snowman',
    category: 'Kids & Play',
    cardColor: const Color(0xFFEAF6FF),
    regions: [
      ColoringRegion(id: 'bg', label: 'Winter Sky', path: ArtPath.rect(0, 0, 1000, 1000), drawOutline: false),
      ColoringRegion(id: 'snow_hill', label: 'Snowy Hill', path: ArtPath.hill(785, 500, 730, 785)),
      ColoringRegion(id: 'flake1', label: 'Snowflake 1', path: ArtPath.star(165, 225, 46, 20, points: 6)),
      ColoringRegion(id: 'flake2', label: 'Snowflake 2', path: ArtPath.star(835, 245, 46, 20, points: 6)),
      ColoringRegion(id: 'bottom_ball', label: 'Bottom Snowball', path: ArtPath.circle(500, 705, 165)),
      ColoringRegion(id: 'mid_ball', label: 'Middle Snowball', path: ArtPath.circle(500, 505, 128)),
      ColoringRegion(id: 'head', label: 'Snowman Head', path: ArtPath.circle(500, 325, 98)),
      ColoringRegion(id: 'scarf_tail', label: 'Scarf Tail', path: ArtPath.rotatedRRect(572, 475, 48, 122, 16, -0.2)),
      ColoringRegion(id: 'scarf', label: 'Cozy Scarf', path: ArtPath.rrect(405, 396, 595, 444, 22)),
      ColoringRegion(id: 'hat_top', label: 'Top Hat', path: ArtPath.rrect(422, 115, 578, 245, 18)),
      ColoringRegion(id: 'hat_band', label: 'Hat Ribbon', path: ArtPath.rrect(422, 206, 578, 240, 6)),
      ColoringRegion(id: 'hat_brim', label: 'Hat Brim', path: ArtPath.rrect(378, 232, 622, 265, 16)),
      ColoringRegion(id: 'nose', label: 'Carrot Nose', path: ArtPath.polygon([const Offset(500, 325), const Offset(595, 342), const Offset(500, 358)])),
      ColoringRegion(id: 'btn1', label: 'Button 1', path: ArtPath.circle(500, 488, 18)),
      ColoringRegion(id: 'btn2', label: 'Button 2', path: ArtPath.circle(500, 545, 18)),
      ColoringRegion(id: 'mitten_l', label: 'Left Mitten', path: ArtPath.circle(265, 455, 38)),
      ColoringRegion(id: 'mitten_r', label: 'Right Mitten', path: ArtPath.circle(735, 455, 38)),
    ],
    detailLines: [
      ColoringDetailLine(
        path: Path()
          ..moveTo(380, 495)
          ..lineTo(295, 465)
          ..moveTo(620, 495)
          ..lineTo(705, 465),
        strokeWidth: 10.0,
      ),
      ColoringDetailLine(path: ArtPath.circle(468, 305, 11), fill: true),
      ColoringDetailLine(path: ArtPath.circle(532, 305, 11), fill: true),
      ColoringDetailLine(path: ArtPath.smile(500, 362, 28, 16), strokeWidth: 6.5),
    ],
    previewPalette: const {
      'bg': Color(0xFFBAE1FF),
      'snow_hill': Color(0xFFF0F9FF),
      'flake1': Color(0xFFFFFFFF),
      'flake2': Color(0xFFFFFFFF),
      'bottom_ball': Color(0xFFFFFFFF),
      'mid_ball': Color(0xFFFFFFFF),
      'head': Color(0xFFFFFFFF),
      'scarf': Color(0xFFFF3B30),
      'scarf_tail': Color(0xFFFF595E),
      'hat_top': Color(0xFF2B2D42),
      'hat_brim': Color(0xFF2B2D42),
      'hat_band': Color(0xFFFFD60A),
      'nose': Color(0xFFFF8C00),
      'btn1': Color(0xFF2E86FF),
      'btn2': Color(0xFF2ECC40),
      'mitten_l': Color(0xFFAF52DE),
      'mitten_r': Color(0xFFAF52DE),
    },
  );
}

ColoringObject _campingTent() {
  return ColoringObject(
    id: 'camping_tent',
    title: 'Starry Camping',
    category: 'Kids & Play',
    cardColor: const Color(0xFFEBEBFF),
    regions: [
      ColoringRegion(id: 'bg', label: 'Night Sky', path: ArtPath.rect(0, 0, 1000, 1000), drawOutline: false),
      ColoringRegion(id: 'moon', label: 'Moon', path: ArtPath.circle(165, 155, 62)),
      ColoringRegion(id: 'star1', label: 'Star 1', path: ArtPath.star(415, 145, 36, 16)),
      ColoringRegion(id: 'star2', label: 'Star 2', path: ArtPath.star(665, 175, 40, 18)),
      ColoringRegion(id: 'star3', label: 'Star 3', path: ArtPath.star(845, 135, 32, 14)),
      ColoringRegion(id: 'mountain', label: 'Hill', path: ArtPath.hill(755, 500, 710, 755)),
      ColoringRegion(id: 'pine1', label: 'Left Pine', path: ArtPath.polygon([const Offset(185, 365), const Offset(85, 765), const Offset(285, 765)])),
      ColoringRegion(id: 'pine2', label: 'Right Pine', path: ArtPath.polygon([const Offset(835, 395), const Offset(735, 765), const Offset(935, 765)])),
      ColoringRegion(id: 'tent_body', label: 'Tent Wall', path: ArtPath.polygon([const Offset(500, 395), const Offset(270, 775), const Offset(730, 775)])),
      ColoringRegion(id: 'tent_door', label: 'Tent Door', path: ArtPath.polygon([const Offset(500, 520), const Offset(405, 775), const Offset(595, 775)])),
      ColoringRegion(id: 'flag', label: 'Tent Flag', path: ArtPath.polygon([const Offset(500, 330), const Offset(572, 355), const Offset(500, 380)])),
      ColoringRegion(id: 'lantern', label: 'Lantern Glow', path: ArtPath.circle(500, 620, 36)),
    ],
    detailLines: [
      ColoringDetailLine(
        path: Path()
          ..moveTo(500, 330)
          ..lineTo(500, 395),
        strokeWidth: 7.0,
      ),
    ],
    previewPalette: const {
      'bg': Color(0xFF2B2D5C),
      'moon': Color(0xFFFFF3B0),
      'star1': Color(0xFFFFD60A),
      'star2': Color(0xFFFFD60A),
      'star3': Color(0xFF9BF6FF),
      'mountain': Color(0xFF52B788),
      'pine1': Color(0xFF2D6A4F),
      'pine2': Color(0xFF2D6A4F),
      'tent_body': Color(0xFFFF8C00),
      'tent_door': Color(0xFF2B2D42),
      'flag': Color(0xFFFF3B30),
      'lantern': Color(0xFFFFE119),
    },
  );
}
