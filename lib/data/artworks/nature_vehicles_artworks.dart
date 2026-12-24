import 'dart:math' as math;
import 'package:material_ui/material_ui.dart';

import '../../domain/models/coloring_object.dart';
import 'artwork_path_helpers.dart';

/// 12 Nature & Vehicle coloring styles for kids!
List<ColoringObject> buildNatureAndVehicleArtworks() {
  return [
    _rainbowSunshine(),
    _mushroomCottage(),
    _sunnySunflower(),
    _bloomingCactus(),
    _autumnMapleLeaf(),
    _waterfallPond(),
    _chooChooTrain(),
    _friendlyFireTruck(),
    _schoolBus(),
    _propAirplane(),
    _deepSeaSubmarine(),
    _peacefulWindmill(),
  ];
}

ColoringObject _rainbowSunshine() {
  Path band(double rOut, double rIn) {
    return Path()
      ..moveTo(500 - rOut, 710)
      ..arcToPoint(Offset(500 + rOut, 710), radius: Radius.circular(rOut))
      ..lineTo(500 + rIn, 710)
      ..arcToPoint(Offset(500 - rIn, 710), radius: Radius.circular(rIn), clockwise: false)
      ..close();
  }

  return ColoringObject(
    id: 'rainbow_sun',
    title: 'Rainbow & Sun',
    category: 'Nature',
    cardColor: const Color(0xFFFFF3EC),
    regions: [
      ColoringRegion(id: 'bg', label: 'Sky', path: ArtPath.rect(0, 0, 1000, 1000), drawOutline: false),
      ColoringRegion(id: 'sun', label: 'Happy Sun', path: ArtPath.circle(500, 185, 86)),
      ColoringRegion(id: 'b1', label: 'Rainbow Band 1', path: band(430, 376)),
      ColoringRegion(id: 'b2', label: 'Rainbow Band 2', path: band(376, 322)),
      ColoringRegion(id: 'b3', label: 'Rainbow Band 3', path: band(322, 268)),
      ColoringRegion(id: 'b4', label: 'Rainbow Band 4', path: band(268, 214)),
      ColoringRegion(id: 'b5', label: 'Rainbow Band 5', path: band(214, 160)),
      ColoringRegion(id: 'b6', label: 'Rainbow Band 6', path: band(160, 106)),
      ColoringRegion(id: 'cloud_l', label: 'Left Cloud', path: ArtPath.cloud(195, 725, 1.35)),
      ColoringRegion(id: 'cloud_r', label: 'Right Cloud', path: ArtPath.cloud(805, 725, 1.35)),
      ColoringRegion(id: 'star1', label: 'Star 1', path: ArtPath.star(165, 225, 42, 18)),
      ColoringRegion(id: 'star2', label: 'Star 2', path: ArtPath.star(835, 225, 42, 18)),
    ],
    detailLines: [
      ColoringDetailLine(path: ArtPath.sunRays(500, 185, 100, 132, count: 10), strokeWidth: 7.0),
      ColoringDetailLine(path: ArtPath.circle(472, 176, 10), fill: true),
      ColoringDetailLine(path: ArtPath.circle(528, 176, 10), fill: true),
      ColoringDetailLine(path: ArtPath.smile(500, 206, 26, 18), strokeWidth: 6.5),
    ],
    previewPalette: const {
      'bg': Color(0xFFD6F3FF),
      'sun': Color(0xFFFFD60A),
      'b1': Color(0xFFFF3B30),
      'b2': Color(0xFFFF8C00),
      'b3': Color(0xFFFFD60A),
      'b4': Color(0xFF2ECC40),
      'b5': Color(0xFF2E86FF),
      'b6': Color(0xFFAF52DE),
      'cloud_l': Color(0xFFFFFFFF),
      'cloud_r': Color(0xFFFFFFFF),
      'star1': Color(0xFFFFE119),
      'star2': Color(0xFFFFE119),
    },
  );
}

ColoringObject _mushroomCottage() {
  return ColoringObject(
    id: 'mushroom_house',
    title: 'Mushroom House',
    category: 'Nature',
    cardColor: const Color(0xFFFFF0EE),
    regions: [
      ColoringRegion(id: 'bg', label: 'Forest Sky', path: ArtPath.rect(0, 0, 1000, 1000), drawOutline: false),
      ColoringRegion(id: 'grass', label: 'Forest Moss', path: ArtPath.hill(785, 500, 740, 785)),
      ColoringRegion(id: 'stem', label: 'House Wall', path: ArtPath.rrect(325, 465, 675, 815, 48)),
      ColoringRegion(id: 'chimney', label: 'Chimney', path: ArtPath.rrect(645, 175, 725, 345, 14)),
      ColoringRegion(id: 'cap', label: 'Mushroom Roof', path: ArtPath.arch(145, 855, 155, 505)),
      ColoringRegion(id: 'spot1', label: 'Roof Spot 1', path: ArtPath.circle(325, 345, 56)),
      ColoringRegion(id: 'spot2', label: 'Roof Spot 2', path: ArtPath.circle(515, 265, 64)),
      ColoringRegion(id: 'spot3', label: 'Roof Spot 3', path: ArtPath.circle(705, 365, 52)),
      ColoringRegion(id: 'spot4', label: 'Roof Spot 4', path: ArtPath.circle(465, 425, 36)),
      ColoringRegion(id: 'door', label: 'Fairy Door', path: ArtPath.arch(425, 575, 615, 815)),
      ColoringRegion(id: 'win_l', label: 'Left Window', path: ArtPath.circle(382, 595, 42)),
      ColoringRegion(id: 'win_r', label: 'Right Window', path: ArtPath.circle(618, 595, 42)),
      ColoringRegion(id: 'mini_stem', label: 'Baby Stem', path: ArtPath.rrect(162, 715, 222, 825, 18)),
      ColoringRegion(id: 'mini_cap', label: 'Baby Cap', path: ArtPath.arch(115, 268, 635, 735)),
    ],
    detailLines: [
      ColoringDetailLine(path: ArtPath.circle(545, 720, 10), fill: true),
    ],
    previewPalette: const {
      'bg': Color(0xFFD8F3FF),
      'grass': Color(0xFF7ED957),
      'stem': Color(0xFFFFF3E2),
      'chimney': Color(0xFFC68B59),
      'cap': Color(0xFFFF4D6D),
      'spot1': Color(0xFFFFFFFF),
      'spot2': Color(0xFFFFFFFF),
      'spot3': Color(0xFFFFFFFF),
      'spot4': Color(0xFFFFFFFF),
      'door': Color(0xFF9C6644),
      'win_l': Color(0xFFFFD60A),
      'win_r': Color(0xFFFFD60A),
      'mini_stem': Color(0xFFFFF3E2),
      'mini_cap': Color(0xFFFF8C00),
    },
  );
}

ColoringObject _sunnySunflower() {
  final petals = <ColoringRegion>[];
  for (var i = 0; i < 12; i++) {
    final a = i * (2 * math.pi / 12);
    petals.add(
      ColoringRegion(
        id: 'spetal_$i',
        label: 'Petal ${i + 1}',
        path: ArtPath.rotatedOval(
          500 + math.cos(a) * 195,
          355 + math.sin(a) * 195,
          82,
          38,
          a,
        ),
      ),
    );
  }
  return ColoringObject(
    id: 'sunflower',
    title: 'Sunny Sunflower',
    category: 'Nature',
    cardColor: const Color(0xFFFFFBE0),
    regions: [
      ColoringRegion(id: 'bg', label: 'Sky', path: ArtPath.rect(0, 0, 1000, 1000), drawOutline: false),
      ColoringRegion(id: 'hill', label: 'Garden', path: ArtPath.hill(820, 500, 775, 820)),
      ColoringRegion(id: 'stem', label: 'Stem', path: ArtPath.rrect(476, 485, 524, 865, 16)),
      ColoringRegion(id: 'leaf_l', label: 'Left Leaf', path: ArtPath.leaf(478, 725, 255, 625, 58)),
      ColoringRegion(id: 'leaf_r', label: 'Right Leaf', path: ArtPath.leaf(522, 685, 755, 585, 58)),
      ...petals,
      ColoringRegion(id: 'center_out', label: 'Seed Ring', path: ArtPath.circle(500, 355, 128)),
      ColoringRegion(id: 'center_in', label: 'Happy Face', path: ArtPath.circle(500, 355, 84)),
    ],
    detailLines: [
      ColoringDetailLine(path: ArtPath.circle(472, 340, 12), fill: true),
      ColoringDetailLine(path: ArtPath.circle(528, 340, 12), fill: true),
      ColoringDetailLine(path: ArtPath.smile(500, 372, 28, 18), strokeWidth: 6.5),
    ],
    previewPalette: const {
      'bg': Color(0xFFCAE9FF),
      'hill': Color(0xFF7ED957),
      'stem': Color(0xFF2ECC40),
      'leaf_l': Color(0xFF52B788),
      'leaf_r': Color(0xFF52B788),
      'center_out': Color(0xFF8D5524),
      'center_in': Color(0xFFC68B59),
      'spetal_0': Color(0xFFFFD60A),
      'spetal_1': Color(0xFFFFC300),
      'spetal_2': Color(0xFFFFD60A),
      'spetal_3': Color(0xFFFFC300),
      'spetal_4': Color(0xFFFFD60A),
      'spetal_5': Color(0xFFFFC300),
      'spetal_6': Color(0xFFFFD60A),
      'spetal_7': Color(0xFFFFC300),
      'spetal_8': Color(0xFFFFD60A),
      'spetal_9': Color(0xFFFFC300),
      'spetal_10': Color(0xFFFFD60A),
      'spetal_11': Color(0xFFFFC300),
    },
  );
}

ColoringObject _bloomingCactus() {
  return ColoringObject(
    id: 'cactus',
    title: 'Blooming Cactus',
    category: 'Nature',
    cardColor: const Color(0xFFECFAF0),
    regions: [
      ColoringRegion(id: 'bg', label: 'Desert Sky', path: ArtPath.rect(0, 0, 1000, 1000), drawOutline: false),
      ColoringRegion(id: 'sun', label: 'Sun', path: ArtPath.circle(835, 145, 62)),
      ColoringRegion(id: 'arm_l', label: 'Left Arm', path: ArtPath.rrect(255, 335, 360, 565, 52)),
      ColoringRegion(id: 'arm_l_j', label: 'Left Joint', path: ArtPath.rrect(295, 475, 445, 565, 40)),
      ColoringRegion(id: 'arm_r', label: 'Right Arm', path: ArtPath.rrect(640, 295, 745, 525, 52)),
      ColoringRegion(id: 'arm_r_j', label: 'Right Joint', path: ArtPath.rrect(555, 435, 705, 525, 40)),
      ColoringRegion(id: 'stem', label: 'Cactus Body', path: ArtPath.rrect(418, 205, 582, 665, 82)),
      ColoringRegion(id: 'bloom1', label: 'Top Flower', path: ArtPath.star(500, 185, 66, 34, points: 6)),
      ColoringRegion(id: 'bloom2', label: 'Arm Flower', path: ArtPath.star(692, 275, 46, 24, points: 5)),
      ColoringRegion(id: 'pot', label: 'Clay Pot', path: ArtPath.polygon([const Offset(320, 685), const Offset(680, 685), const Offset(625, 920), const Offset(375, 920)])),
      ColoringRegion(id: 'pot_band', label: 'Pot Stripe', path: ArtPath.polygon([const Offset(342, 775), const Offset(658, 775), const Offset(646, 835), const Offset(354, 835)])),
      ColoringRegion(id: 'pot_rim', label: 'Pot Rim', path: ArtPath.rrect(288, 635, 712, 695, 24)),
    ],
    detailLines: [
      ColoringDetailLine(path: ArtPath.circle(468, 375, 12), fill: true),
      ColoringDetailLine(path: ArtPath.circle(532, 375, 12), fill: true),
      ColoringDetailLine(path: ArtPath.smile(500, 405, 26, 16), strokeWidth: 6.5),
    ],
    previewPalette: const {
      'bg': Color(0xFFFFF6DE),
      'sun': Color(0xFFFFD60A),
      'stem': Color(0xFF52B788),
      'arm_l': Color(0xFF40916C),
      'arm_l_j': Color(0xFF40916C),
      'arm_r': Color(0xFF40916C),
      'arm_r_j': Color(0xFF40916C),
      'bloom1': Color(0xFFFF4D94),
      'bloom2': Color(0xFFFFD60A),
      'pot': Color(0xFFE76F51),
      'pot_band': Color(0xFF2E86FF),
      'pot_rim': Color(0xFFF4A261),
    },
  );
}

ColoringObject _autumnMapleLeaf() {
  return ColoringObject(
    id: 'autumn_leaf',
    title: 'Autumn Leaves',
    category: 'Nature',
    cardColor: const Color(0xFFFFF2E2),
    regions: [
      ColoringRegion(id: 'bg', label: 'Autumn Sky', path: ArtPath.rect(0, 0, 1000, 1000), drawOutline: false),
      ColoringRegion(id: 'stem', label: 'Leaf Stem', path: ArtPath.rrect(482, 695, 518, 915, 14)),
      ColoringRegion(id: 'lobe_t', label: 'Top Lobe', path: ArtPath.leaf(500, 500, 500, 115, 125)),
      ColoringRegion(id: 'lobe_l1', label: 'Upper Left Lobe', path: ArtPath.leaf(500, 515, 155, 315, 105)),
      ColoringRegion(id: 'lobe_r1', label: 'Upper Right Lobe', path: ArtPath.leaf(500, 515, 845, 315, 105)),
      ColoringRegion(id: 'lobe_l2', label: 'Lower Left Lobe', path: ArtPath.leaf(500, 565, 185, 665, 86)),
      ColoringRegion(id: 'lobe_r2', label: 'Lower Right Lobe', path: ArtPath.leaf(500, 565, 815, 665, 86)),
      ColoringRegion(id: 'center', label: 'Leaf Heart', path: ArtPath.circle(500, 535, 115)),
      ColoringRegion(id: 'acorn_nut', label: 'Acorn', path: ArtPath.oval(805, 825, 54, 62)),
      ColoringRegion(id: 'acorn_cap', label: 'Acorn Cap', path: ArtPath.arch(742, 868, 728, 795)),
      ColoringRegion(id: 'mini_leaf', label: 'Mini Leaf', path: ArtPath.leaf(135, 865, 285, 765, 42)),
    ],
    detailLines: [
      ColoringDetailLine(
        path: Path()
          ..moveTo(500, 710)
          ..lineTo(500, 215)
          ..moveTo(500, 520)
          ..lineTo(245, 365)
          ..moveTo(500, 520)
          ..lineTo(755, 365),
        strokeWidth: 7.0,
      ),
    ],
    previewPalette: const {
      'bg': Color(0xFFFFF8E8),
      'stem': Color(0xFF8D5524),
      'lobe_t': Color(0xFFFF595E),
      'lobe_l1': Color(0xFFFF8C00),
      'lobe_r1': Color(0xFFFF8C00),
      'lobe_l2': Color(0xFFFFCA3A),
      'lobe_r2': Color(0xFFFFCA3A),
      'center': Color(0xFFFF9F1C),
      'acorn_nut': Color(0xFFC68B59),
      'acorn_cap': Color(0xFF6F4518),
      'mini_leaf': Color(0xFF7ED957),
    },
  );
}

ColoringObject _waterfallPond() {
  return ColoringObject(
    id: 'waterfall',
    title: 'Waterfall Pond',
    category: 'Nature',
    cardColor: const Color(0xFFE6FAFF),
    regions: [
      ColoringRegion(id: 'bg', label: 'Sky', path: ArtPath.rect(0, 0, 1000, 1000), drawOutline: false),
      ColoringRegion(id: 'sun', label: 'Sun', path: ArtPath.circle(165, 138, 62)),
      ColoringRegion(id: 'cloud', label: 'Cloud', path: ArtPath.cloud(785, 145, 0.85)),
      ColoringRegion(id: 'cliff_l', label: 'Left Cliff', path: ArtPath.polygon([const Offset(0, 325), const Offset(390, 325), const Offset(365, 745), const Offset(0, 745)])),
      ColoringRegion(id: 'cliff_r', label: 'Right Cliff', path: ArtPath.polygon([const Offset(610, 325), const Offset(1000, 325), const Offset(1000, 745), const Offset(635, 745)])),
      ColoringRegion(id: 'falls', label: 'Waterfall', path: ArtPath.rrect(365, 320, 635, 765, 22)),
      ColoringRegion(id: 'bush_l', label: 'Left Bush', path: ArtPath.cloud(175, 315, 1.35)),
      ColoringRegion(id: 'bush_r', label: 'Right Bush', path: ArtPath.cloud(835, 315, 1.35)),
      ColoringRegion(id: 'pond', label: 'Sparkling Pond', path: ArtPath.hill(735, 500, 695, 735)),
      ColoringRegion(id: 'foam1', label: 'Splash Foam 1', path: ArtPath.circle(425, 745, 56)),
      ColoringRegion(id: 'foam2', label: 'Splash Foam 2', path: ArtPath.circle(500, 735, 66)),
      ColoringRegion(id: 'foam3', label: 'Splash Foam 3', path: ArtPath.circle(575, 745, 56)),
      ColoringRegion(id: 'rock_l', label: 'Smooth Rock 1', path: ArtPath.oval(175, 825, 92, 54)),
      ColoringRegion(id: 'rock_r', label: 'Smooth Rock 2', path: ArtPath.oval(835, 835, 92, 54)),
    ],
    detailLines: [
      ColoringDetailLine(
        path: Path()
          ..moveTo(435, 375)
          ..lineTo(435, 655)
          ..moveTo(500, 360)
          ..lineTo(500, 655)
          ..moveTo(565, 375)
          ..lineTo(565, 655),
        strokeWidth: 7.0,
        color: Colors.white,
      ),
    ],
    previewPalette: const {
      'bg': Color(0xFFD6F3FF),
      'sun': Color(0xFFFFD60A),
      'cloud': Color(0xFFFFFFFF),
      'cliff_l': Color(0xFFB08968),
      'cliff_r': Color(0xFFB08968),
      'bush_l': Color(0xFF2ECC40),
      'bush_r': Color(0xFF52B788),
      'falls': Color(0xFF4CC9F0),
      'pond': Color(0xFF2E86FF),
      'foam1': Color(0xFFFFFFFF),
      'foam2': Color(0xFFFFFFFF),
      'foam3': Color(0xFFFFFFFF),
      'rock_l': Color(0xFF8D99AE),
      'rock_r': Color(0xFF8D99AE),
    },
  );
}

ColoringObject _chooChooTrain() {
  return ColoringObject(
    id: 'train',
    title: 'Choo-Choo Train',
    category: 'Vehicles',
    cardColor: const Color(0xFFFFEFEF),
    regions: [
      ColoringRegion(id: 'bg', label: 'Sky', path: ArtPath.rect(0, 0, 1000, 1000), drawOutline: false),
      ColoringRegion(id: 'puff1', label: 'Steam Puff 1', path: ArtPath.circle(285, 225, 58)),
      ColoringRegion(id: 'puff2', label: 'Steam Puff 2', path: ArtPath.circle(395, 175, 68)),
      ColoringRegion(id: 'puff3', label: 'Steam Puff 3', path: ArtPath.circle(525, 155, 74)),
      ColoringRegion(id: 'tracks', label: 'Grass & Tracks', path: ArtPath.rect(0, 775, 1000, 1000)),
      ColoringRegion(id: 'chimney', label: 'Chimney', path: ArtPath.rrect(215, 315, 305, 475, 16)),
      ColoringRegion(id: 'boiler', label: 'Engine Body', path: ArtPath.rrect(165, 455, 505, 685, 34)),
      ColoringRegion(id: 'cab', label: 'Driver Cab', path: ArtPath.rrect(475, 325, 725, 685, 26)),
      ColoringRegion(id: 'roof', label: 'Cab Roof', path: ArtPath.rrect(445, 290, 755, 345, 20)),
      ColoringRegion(id: 'window', label: 'Cab Window', path: ArtPath.rrect(525, 385, 675, 515, 20)),
      ColoringRegion(id: 'bumper', label: 'Front Guard', path: ArtPath.polygon([const Offset(165, 615), const Offset(85, 715), const Offset(185, 715)])),
      ColoringRegion(id: 'car2', label: 'Coal Car', path: ArtPath.rrect(755, 485, 935, 685, 22)),
      ColoringRegion(id: 'wheel1', label: 'Front Wheel', path: ArtPath.circle(265, 715, 68)),
      ColoringRegion(id: 'wheel2', label: 'Middle Wheel', path: ArtPath.circle(425, 715, 68)),
      ColoringRegion(id: 'wheel3', label: 'Big Wheel', path: ArtPath.circle(615, 705, 82)),
      ColoringRegion(id: 'wheel4', label: 'Back Wheel', path: ArtPath.circle(845, 715, 62)),
    ],
    detailLines: [
      ColoringDetailLine(path: ArtPath.circle(265, 715, 22), fill: true, color: Colors.white),
      ColoringDetailLine(path: ArtPath.circle(425, 715, 22), fill: true, color: Colors.white),
      ColoringDetailLine(path: ArtPath.circle(615, 705, 28), fill: true, color: Colors.white),
      ColoringDetailLine(path: ArtPath.circle(845, 715, 20), fill: true, color: Colors.white),
    ],
    previewPalette: const {
      'bg': Color(0xFFCAE9FF),
      'puff1': Color(0xFFFFFFFF),
      'puff2': Color(0xFFFFFFFF),
      'puff3': Color(0xFFFFFFFF),
      'tracks': Color(0xFF7ED957),
      'chimney': Color(0xFF2B2D42),
      'boiler': Color(0xFFFF3B30),
      'cab': Color(0xFF2E86FF),
      'roof': Color(0xFFFFD60A),
      'window': Color(0xFFE8FAFF),
      'bumper': Color(0xFFFF8C00),
      'car2': Color(0xFF2ECC40),
      'wheel1': Color(0xFF2B2D42),
      'wheel2': Color(0xFF2B2D42),
      'wheel3': Color(0xFFFFD60A),
      'wheel4': Color(0xFF2B2D42),
    },
  );
}

ColoringObject _friendlyFireTruck() {
  return ColoringObject(
    id: 'fire_truck',
    title: 'Fire Truck',
    category: 'Vehicles',
    cardColor: const Color(0xFFFFECEC),
    regions: [
      ColoringRegion(id: 'bg', label: 'Sky', path: ArtPath.rect(0, 0, 1000, 1000), drawOutline: false),
      ColoringRegion(id: 'road', label: 'Road', path: ArtPath.rect(0, 765, 1000, 1000)),
      ColoringRegion(id: 'siren', label: 'Flashing Light', path: ArtPath.arch(655, 735, 315, 390)),
      ColoringRegion(id: 'ladder', label: 'Rescue Ladder', path: ArtPath.rotatedRRect(415, 315, 455, 62, 14, -0.18)),
      ColoringRegion(id: 'body', label: 'Truck Body', path: ArtPath.rrect(125, 445, 625, 715, 26)),
      ColoringRegion(id: 'stripe', label: 'Safety Stripe', path: ArtPath.rrect(125, 585, 875, 638, 8)),
      ColoringRegion(id: 'cab', label: 'Front Cab', path: ArtPath.rrect(605, 385, 875, 715, 34)),
      ColoringRegion(id: 'window', label: 'Windshield', path: ArtPath.rrect(665, 435, 835, 555, 22)),
      ColoringRegion(id: 'door_box', label: 'Equipment Door', path: ArtPath.rrect(195, 485, 425, 565, 16)),
      ColoringRegion(id: 'headlight', label: 'Headlight', path: ArtPath.circle(862, 665, 24)),
      ColoringRegion(id: 'wheel_l', label: 'Back Tire', path: ArtPath.circle(285, 725, 84)),
      ColoringRegion(id: 'hub_l', label: 'Back Hub', path: ArtPath.circle(285, 725, 42)),
      ColoringRegion(id: 'wheel_r', label: 'Front Tire', path: ArtPath.circle(735, 725, 84)),
      ColoringRegion(id: 'hub_r', label: 'Front Hub', path: ArtPath.circle(735, 725, 42)),
    ],
    detailLines: [
      ColoringDetailLine(
        path: Path()
          ..moveTo(265, 325)
          ..lineTo(278, 372)
          ..moveTo(355, 308)
          ..lineTo(368, 355)
          ..moveTo(445, 292)
          ..lineTo(458, 338)
          ..moveTo(535, 276)
          ..lineTo(548, 322),
        strokeWidth: 7.0,
      ),
    ],
    previewPalette: const {
      'bg': Color(0xFFD6F3FF),
      'road': Color(0xFF8D99AE),
      'siren': Color(0xFF2E86FF),
      'ladder': Color(0xFFFFF3E2),
      'body': Color(0xFFFF3B30),
      'cab': Color(0xFFFF3B30),
      'stripe': Color(0xFFFFD60A),
      'window': Color(0xFF9BF6FF),
      'door_box': Color(0xFFE5E5E5),
      'headlight': Color(0xFFFFE119),
      'wheel_l': Color(0xFF2B2D42),
      'wheel_r': Color(0xFF2B2D42),
      'hub_l': Color(0xFFFFD60A),
      'hub_r': Color(0xFFFFD60A),
    },
  );
}

ColoringObject _schoolBus() {
  return ColoringObject(
    id: 'school_bus',
    title: 'School Bus',
    category: 'Vehicles',
    cardColor: const Color(0xFFFFF9DA),
    regions: [
      ColoringRegion(id: 'bg', label: 'Sky', path: ArtPath.rect(0, 0, 1000, 1000), drawOutline: false),
      ColoringRegion(id: 'sun', label: 'Sun', path: ArtPath.circle(145, 145, 58)),
      ColoringRegion(id: 'road', label: 'Street', path: ArtPath.rect(0, 765, 1000, 1000)),
      ColoringRegion(id: 'bus_body', label: 'Bus Body', path: ArtPath.rrect(125, 345, 795, 715, 42)),
      ColoringRegion(id: 'hood', label: 'Front Hood', path: ArtPath.rrect(755, 505, 905, 715, 34)),
      ColoringRegion(id: 'stripe', label: 'Bus Stripe', path: ArtPath.rrect(125, 585, 905, 628, 6)),
      ColoringRegion(id: 'win1', label: 'Window 1', path: ArtPath.rrect(175, 405, 305, 535, 18)),
      ColoringRegion(id: 'win2', label: 'Window 2', path: ArtPath.rrect(335, 405, 465, 535, 18)),
      ColoringRegion(id: 'win3', label: 'Window 3', path: ArtPath.rrect(495, 405, 625, 535, 18)),
      ColoringRegion(id: 'win4', label: 'Front Window', path: ArtPath.rrect(655, 405, 765, 535, 18)),
      ColoringRegion(id: 'wheel_l', label: 'Back Tire', path: ArtPath.circle(285, 725, 84)),
      ColoringRegion(id: 'hub_l', label: 'Back Hub', path: ArtPath.circle(285, 725, 40)),
      ColoringRegion(id: 'wheel_r', label: 'Front Tire', path: ArtPath.circle(755, 725, 84)),
      ColoringRegion(id: 'hub_r', label: 'Front Hub', path: ArtPath.circle(755, 725, 40)),
      ColoringRegion(id: 'headlight', label: 'Headlight', path: ArtPath.circle(890, 665, 22)),
    ],
    detailLines: const [],
    previewPalette: const {
      'bg': Color(0xFFCAE9FF),
      'sun': Color(0xFFFFD60A),
      'road': Color(0xFF6D6875),
      'bus_body': Color(0xFFFFD60A),
      'hood': Color(0xFFFFD60A),
      'stripe': Color(0xFF2B2D42),
      'win1': Color(0xFF9BF6FF),
      'win2': Color(0xFF9BF6FF),
      'win3': Color(0xFF9BF6FF),
      'win4': Color(0xFF9BF6FF),
      'wheel_l': Color(0xFF2B2D42),
      'wheel_r': Color(0xFF2B2D42),
      'hub_l': Color(0xFFE5E5E5),
      'hub_r': Color(0xFFE5E5E5),
      'headlight': Color(0xFFFF8C00),
    },
  );
}

ColoringObject _propAirplane() {
  return ColoringObject(
    id: 'airplane',
    title: 'Sky Airplane',
    category: 'Vehicles',
    cardColor: const Color(0xFFE6F4FF),
    regions: [
      ColoringRegion(id: 'bg', label: 'Sky', path: ArtPath.rect(0, 0, 1000, 1000), drawOutline: false),
      ColoringRegion(id: 'cloud1', label: 'Top Cloud', path: ArtPath.cloud(225, 195, 0.92)),
      ColoringRegion(id: 'cloud2', label: 'Bottom Cloud', path: ArtPath.cloud(775, 795, 0.95)),
      ColoringRegion(id: 'top_wing', label: 'Top Wing', path: ArtPath.rotatedRRect(515, 325, 325, 82, 34, -0.15)),
      ColoringRegion(id: 'tail_fin', label: 'Tail Fin', path: ArtPath.polygon([const Offset(165, 475), const Offset(135, 325), const Offset(275, 445)])),
      ColoringRegion(id: 'body', label: 'Plane Body', path: ArtPath.rotatedOval(505, 515, 345, 118, -0.12)),
      ColoringRegion(id: 'stripe', label: 'Plane Stripe', path: ArtPath.rotatedRRect(505, 525, 595, 36, 16, -0.12)),
      ColoringRegion(id: 'nose', label: 'Nose Spinner', path: ArtPath.circle(845, 475, 46)),
      ColoringRegion(id: 'prop', label: 'Propeller', path: ArtPath.rotatedOval(878, 472, 24, 138, -0.12)),
      ColoringRegion(id: 'bot_wing', label: 'Front Wing', path: ArtPath.rotatedRRect(495, 625, 325, 82, 34, -0.15)),
      ColoringRegion(id: 'win1', label: 'Window 1', path: ArtPath.circle(465, 485, 32)),
      ColoringRegion(id: 'win2', label: 'Window 2', path: ArtPath.circle(555, 472, 32)),
      ColoringRegion(id: 'win3', label: 'Cockpit', path: ArtPath.circle(655, 460, 36)),
    ],
    detailLines: const [],
    previewPalette: const {
      'bg': Color(0xFFCAE9FF),
      'cloud1': Color(0xFFFFFFFF),
      'cloud2': Color(0xFFFFFFFF),
      'body': Color(0xFFFF595E),
      'stripe': Color(0xFFFFD60A),
      'top_wing': Color(0xFF2E86FF),
      'bot_wing': Color(0xFF2E86FF),
      'tail_fin': Color(0xFFFFD60A),
      'nose': Color(0xFFFFD60A),
      'prop': Color(0xFF2B2D42),
      'win1': Color(0xFF9BF6FF),
      'win2': Color(0xFF9BF6FF),
      'win3': Color(0xFF9BF6FF),
    },
  );
}

ColoringObject _deepSeaSubmarine() {
  return ColoringObject(
    id: 'submarine',
    title: 'Submarine',
    category: 'Vehicles',
    cardColor: const Color(0xFFE3F5FF),
    regions: [
      ColoringRegion(id: 'bg', label: 'Deep Ocean', path: ArtPath.rect(0, 0, 1000, 1000), drawOutline: false),
      ColoringRegion(id: 'seabed', label: 'Ocean Floor', path: ArtPath.hill(825, 500, 775, 830)),
      ColoringRegion(id: 'bubble1', label: 'Bubble 1', path: ArtPath.circle(165, 225, 36)),
      ColoringRegion(id: 'bubble2', label: 'Bubble 2', path: ArtPath.circle(235, 315, 26)),
      ColoringRegion(id: 'bubble3', label: 'Bubble 3', path: ArtPath.circle(815, 235, 38)),
      ColoringRegion(id: 'periscope', label: 'Periscope', path: ArtPath.rrect(476, 175, 524, 345, 16)),
      ColoringRegion(id: 'peri_top', label: 'Periscope Eye', path: ArtPath.rrect(476, 165, 585, 225, 18)),
      ColoringRegion(id: 'tower', label: 'Conning Tower', path: ArtPath.rrect(395, 315, 605, 455, 36)),
      ColoringRegion(id: 'prop', label: 'Propeller', path: ArtPath.oval(145, 565, 32, 92)),
      ColoringRegion(id: 'hull', label: 'Submarine Hull', path: ArtPath.oval(525, 565, 335, 178)),
      ColoringRegion(id: 'stripe', label: 'Hull Stripe', path: ArtPath.rrect(215, 625, 835, 675, 20)),
      ColoringRegion(id: 'port1', label: 'Window 1', path: ArtPath.circle(365, 545, 54)),
      ColoringRegion(id: 'port2', label: 'Window 2', path: ArtPath.circle(525, 545, 54)),
      ColoringRegion(id: 'port3', label: 'Window 3', path: ArtPath.circle(685, 545, 54)),
      ColoringRegion(id: 'fish', label: 'Little Fish', path: ArtPath.oval(815, 835, 64, 34)),
      ColoringRegion(id: 'fish_tail', label: 'Fish Tail', path: ArtPath.polygon([const Offset(875, 835), const Offset(930, 800), const Offset(930, 870)])),
    ],
    detailLines: [
      ColoringDetailLine(path: ArtPath.circle(785, 828, 7), fill: true),
    ],
    previewPalette: const {
      'bg': Color(0xFF4CC9F0),
      'seabed': Color(0xFFFFE6A7),
      'bubble1': Color(0xFFE8FAFF),
      'bubble2': Color(0xFFE8FAFF),
      'bubble3': Color(0xFFE8FAFF),
      'hull': Color(0xFFFFD60A),
      'tower': Color(0xFFFFB703),
      'periscope': Color(0xFFFF8C00),
      'peri_top': Color(0xFFFF595E),
      'prop': Color(0xFFFF595E),
      'stripe': Color(0xFFFF595E),
      'port1': Color(0xFF9BF6FF),
      'port2': Color(0xFF9BF6FF),
      'port3': Color(0xFF9BF6FF),
      'fish': Color(0xFFFF4D94),
      'fish_tail': Color(0xFFFFD60A),
    },
  );
}

ColoringObject _peacefulWindmill() {
  final blades = <ColoringRegion>[];
  for (var i = 0; i < 4; i++) {
    final a = math.pi / 4 + i * (math.pi / 2);
    blades.add(
      ColoringRegion(
        id: 'sail_$i',
        label: 'Windmill Sail ${i + 1}',
        path: ArtPath.rotatedRRect(
          500 + math.cos(a) * 185,
          365 + math.sin(a) * 185,
          255,
          68,
          16,
          a,
        ),
      ),
    );
  }
  return ColoringObject(
    id: 'windmill',
    title: 'Tulip Windmill',
    category: 'Nature',
    cardColor: const Color(0xFFEFFAE8),
    regions: [
      ColoringRegion(id: 'bg', label: 'Sky', path: ArtPath.rect(0, 0, 1000, 1000), drawOutline: false),
      ColoringRegion(id: 'sun', label: 'Sun', path: ArtPath.circle(145, 138, 60)),
      ColoringRegion(id: 'hill', label: 'Tulip Hill', path: ArtPath.hill(765, 500, 710, 765)),
      ColoringRegion(id: 'tower', label: 'Mill Tower', path: ArtPath.polygon([const Offset(395, 365), const Offset(605, 365), const Offset(675, 795), const Offset(325, 795)])),
      ColoringRegion(id: 'roof', label: 'Mill Dome', path: ArtPath.arch(385, 615, 255, 385)),
      ColoringRegion(id: 'door', label: 'Door', path: ArtPath.arch(455, 545, 655, 795)),
      ColoringRegion(id: 'win', label: 'Window', path: ArtPath.circle(500, 545, 42)),
      ...blades,
      ColoringRegion(id: 'hub', label: 'Hub', path: ArtPath.circle(500, 365, 42)),
      ColoringRegion(id: 'tulip1', label: 'Tulip 1', path: ArtPath.circle(175, 835, 38)),
      ColoringRegion(id: 'tulip2', label: 'Tulip 2', path: ArtPath.circle(265, 855, 38)),
      ColoringRegion(id: 'tulip3', label: 'Tulip 3', path: ArtPath.circle(785, 845, 38)),
    ],
    detailLines: const [],
    previewPalette: const {
      'bg': Color(0xFFCAE9FF),
      'sun': Color(0xFFFFD60A),
      'hill': Color(0xFF7ED957),
      'tower': Color(0xFFFFF3E2),
      'roof': Color(0xFFFF595E),
      'door': Color(0xFF9C6644),
      'win': Color(0xFF9BF6FF),
      'sail_0': Color(0xFFFFD60A),
      'sail_1': Color(0xFF2E86FF),
      'sail_2': Color(0xFFFFD60A),
      'sail_3': Color(0xFF2E86FF),
      'hub': Color(0xFFFF595E),
      'tulip1': Color(0xFFFF4D94),
      'tulip2': Color(0xFFFF8C00),
      'tulip3': Color(0xFFAF52DE),
    },
  );
}
