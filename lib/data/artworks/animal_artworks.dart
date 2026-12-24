import 'dart:math' as math;
import 'package:material_ui/material_ui.dart';

import '../../domain/models/coloring_object.dart';
import 'artwork_path_helpers.dart';

/// 12 additional gentle, cheerful animals for kids to color.
List<ColoringObject> buildAnimalArtworks() {
  return [
    _playfulKitten(),
    _happyTurtle(),
    _babyGiraffe(),
    _cozyPanda(),
    _smilingWhale(),
    _friendlyOwl(),
    _busyHoneybee(),
    _proudPeacock(),
    _fluffySheep(),
    _littleDuckling(),
    _happyCrab(),
    _cozySnail(),
  ];
}

ColoringObject _playfulKitten() {
  return ColoringObject(
    id: 'kitten',
    title: 'Playful Kitten',
    category: 'Animals',
    cardColor: const Color(0xFFFFF0F5),
    regions: [
      ColoringRegion(id: 'bg', label: 'Room', path: ArtPath.rect(0, 0, 1000, 1000), drawOutline: false),
      ColoringRegion(id: 'rug', label: 'Cozy Rug', path: ArtPath.oval(500, 825, 420, 105)),
      ColoringRegion(
        id: 'tail',
        label: 'Curly Tail',
        path: Path()
          ..moveTo(615, 725)
          ..cubicTo(745, 725, 785, 585, 725, 520)
          ..cubicTo(690, 495, 658, 532, 682, 568)
          ..cubicTo(712, 610, 682, 678, 608, 678)
          ..close(),
      ),
      ColoringRegion(id: 'body', label: 'Kitten Body', path: ArtPath.oval(465, 655, 160, 152)),
      ColoringRegion(id: 'belly', label: 'Belly', path: ArtPath.oval(465, 675, 92, 105)),
      ColoringRegion(id: 'ear_l', label: 'Left Ear', path: ArtPath.polygon([const Offset(335, 315), const Offset(355, 168), const Offset(455, 255)])),
      ColoringRegion(id: 'ear_r', label: 'Right Ear', path: ArtPath.polygon([const Offset(595, 315), const Offset(575, 168), const Offset(475, 255)])),
      ColoringRegion(id: 'ear_in_l', label: 'Left Inner Ear', path: ArtPath.polygon([const Offset(356, 295), const Offset(368, 205), const Offset(432, 260)])),
      ColoringRegion(id: 'ear_in_r', label: 'Right Inner Ear', path: ArtPath.polygon([const Offset(574, 295), const Offset(562, 205), const Offset(498, 260)])),
      ColoringRegion(id: 'head', label: 'Head', path: ArtPath.oval(465, 368, 156, 134)),
      ColoringRegion(id: 'collar', label: 'Collar', path: ArtPath.rrect(360, 488, 570, 528, 18)),
      ColoringRegion(id: 'bell', label: 'Bell', path: ArtPath.circle(465, 542, 26)),
      ColoringRegion(id: 'nose', label: 'Nose', path: ArtPath.polygon([const Offset(445, 382), const Offset(485, 382), const Offset(465, 405)])),
      ColoringRegion(id: 'paw_l', label: 'Left Paw', path: ArtPath.oval(372, 795, 52, 34)),
      ColoringRegion(id: 'paw_r', label: 'Right Paw', path: ArtPath.oval(556, 795, 52, 34)),
      ColoringRegion(id: 'yarn', label: 'Yarn Ball', path: ArtPath.circle(768, 765, 76)),
    ],
    detailLines: [
      ColoringDetailLine(path: ArtPath.circle(408, 354, 15), fill: true),
      ColoringDetailLine(path: ArtPath.circle(522, 354, 15), fill: true),
      ColoringDetailLine(path: ArtPath.smile(465, 412, 24, 16), strokeWidth: 6.5),
      ColoringDetailLine(
        path: Path()
          ..moveTo(315, 382)
          ..lineTo(378, 388)
          ..moveTo(312, 412)
          ..lineTo(378, 408)
          ..moveTo(615, 382)
          ..lineTo(552, 388)
          ..moveTo(618, 412)
          ..lineTo(552, 408)
          ..moveTo(712, 735)
          ..quadraticBezierTo(775, 725, 825, 795)
          ..moveTo(725, 815)
          ..quadraticBezierTo(775, 765, 835, 742),
        strokeWidth: 6.0,
      ),
    ],
    previewPalette: const {
      'bg': Color(0xFFFFF6EA),
      'rug': Color(0xFFFFC8DD),
      'body': Color(0xFFFFB76B),
      'head': Color(0xFFFFB76B),
      'tail': Color(0xFFFF9F45),
      'ear_l': Color(0xFFFFB76B),
      'ear_r': Color(0xFFFFB76B),
      'ear_in_l': Color(0xFFFFB3BA),
      'ear_in_r': Color(0xFFFFB3BA),
      'belly': Color(0xFFFFF3E2),
      'paw_l': Color(0xFFFFF3E2),
      'paw_r': Color(0xFFFFF3E2),
      'collar': Color(0xFF2E86FF),
      'bell': Color(0xFFFFD60A),
      'nose': Color(0xFFFF6B9D),
      'yarn': Color(0xFFAF52DE),
    },
  );
}

ColoringObject _happyTurtle() {
  return ColoringObject(
    id: 'turtle',
    title: 'Happy Turtle',
    category: 'Animals',
    cardColor: const Color(0xFFE7F9EF),
    regions: [
      ColoringRegion(id: 'bg', label: 'Sky', path: ArtPath.rect(0, 0, 1000, 1000), drawOutline: false),
      ColoringRegion(id: 'sun', label: 'Sun', path: ArtPath.circle(145, 145, 62)),
      ColoringRegion(id: 'grass', label: 'Grass', path: ArtPath.hill(750, 500, 710, 755)),
      ColoringRegion(id: 'tail', label: 'Tail', path: ArtPath.polygon([const Offset(185, 645), const Offset(110, 675), const Offset(205, 695)])),
      ColoringRegion(id: 'leg1', label: 'Back Leg', path: ArtPath.rrect(255, 645, 355, 788, 34)),
      ColoringRegion(id: 'leg2', label: 'Front Leg', path: ArtPath.rrect(555, 645, 655, 788, 34)),
      ColoringRegion(id: 'neck', label: 'Neck', path: ArtPath.rrect(675, 495, 795, 610, 32)),
      ColoringRegion(id: 'head', label: 'Turtle Head', path: ArtPath.circle(815, 485, 86)),
      ColoringRegion(id: 'cheek', label: 'Cheek', path: ArtPath.circle(828, 518, 22)),
      ColoringRegion(id: 'shell', label: 'Shell', path: ArtPath.arch(195, 725, 345, 680)),
      ColoringRegion(id: 'shell_rim', label: 'Shell Rim', path: ArtPath.rrect(175, 640, 745, 695, 26)),
      ColoringRegion(id: 'hex_c', label: 'Center Patch', path: ArtPath.regularPolygon(460, 505, 84, 6)),
      ColoringRegion(id: 'hex_l', label: 'Left Patch', path: ArtPath.regularPolygon(318, 558, 62, 6)),
      ColoringRegion(id: 'hex_r', label: 'Right Patch', path: ArtPath.regularPolygon(602, 558, 62, 6)),
      ColoringRegion(id: 'hex_t', label: 'Top Patch', path: ArtPath.regularPolygon(460, 385, 52, 6)),
    ],
    detailLines: [
      ColoringDetailLine(path: ArtPath.circle(838, 464, 14), fill: true),
      ColoringDetailLine(path: ArtPath.circle(834, 459, 4.5), fill: true, color: Colors.white),
      ColoringDetailLine(path: ArtPath.smile(855, 512, 24, 16), strokeWidth: 6.5),
    ],
    previewPalette: const {
      'bg': Color(0xFFD6F3FF),
      'sun': Color(0xFFFFD60A),
      'grass': Color(0xFF7ED957),
      'head': Color(0xFF52B788),
      'neck': Color(0xFF52B788),
      'leg1': Color(0xFF52B788),
      'leg2': Color(0xFF52B788),
      'tail': Color(0xFF52B788),
      'cheek': Color(0xFFFFB3BA),
      'shell': Color(0xFF2D6A4F),
      'shell_rim': Color(0xFFFFD60A),
      'hex_c': Color(0xFF40916C),
      'hex_l': Color(0xFF74C69D),
      'hex_r': Color(0xFF74C69D),
      'hex_t': Color(0xFF74C69D),
    },
  );
}

ColoringObject _babyGiraffe() {
  return ColoringObject(
    id: 'giraffe',
    title: 'Baby Giraffe',
    category: 'Animals',
    cardColor: const Color(0xFFFFF8DC),
    regions: [
      ColoringRegion(id: 'bg', label: 'Sky', path: ArtPath.rect(0, 0, 1000, 1000), drawOutline: false),
      ColoringRegion(id: 'sun', label: 'Sun', path: ArtPath.circle(845, 130, 58)),
      ColoringRegion(id: 'savanna', label: 'Meadow', path: ArtPath.hill(790, 500, 745, 790)),
      ColoringRegion(id: 'tree_branch', label: 'Branch', path: ArtPath.rrect(0, 175, 295, 215, 16)),
      ColoringRegion(id: 'leaf1', label: 'Leaf 1', path: ArtPath.leaf(230, 185, 345, 125, 26)),
      ColoringRegion(id: 'leaf2', label: 'Leaf 2', path: ArtPath.leaf(255, 200, 355, 260, 26)),
      ColoringRegion(id: 'leaf3', label: 'Leaf 3', path: ArtPath.leaf(150, 180, 220, 95, 26)),
      ColoringRegion(id: 'leg1', label: 'Leg 1', path: ArtPath.rrect(475, 650, 535, 845, 20)),
      ColoringRegion(id: 'leg2', label: 'Leg 2', path: ArtPath.rrect(545, 650, 605, 845, 20)),
      ColoringRegion(id: 'leg3', label: 'Leg 3', path: ArtPath.rrect(675, 650, 735, 845, 20)),
      ColoringRegion(id: 'leg4', label: 'Leg 4', path: ArtPath.rrect(745, 650, 805, 845, 20)),
      ColoringRegion(id: 'body', label: 'Giraffe Body', path: ArtPath.oval(642, 595, 175, 112)),
      ColoringRegion(id: 'neck', label: 'Long Neck', path: ArtPath.rotatedRRect(470, 395, 92, 340, 36, -0.22)),
      ColoringRegion(id: 'horn1', label: 'Horn 1', path: ArtPath.circle(415, 125, 20)),
      ColoringRegion(id: 'horn2', label: 'Horn 2', path: ArtPath.circle(475, 125, 20)),
      ColoringRegion(id: 'ear_l', label: 'Left Ear', path: ArtPath.leaf(385, 185, 315, 155, 20)),
      ColoringRegion(id: 'ear_r', label: 'Right Ear', path: ArtPath.leaf(500, 185, 575, 165, 20)),
      ColoringRegion(id: 'head', label: 'Head', path: ArtPath.oval(425, 215, 96, 72)),
      ColoringRegion(id: 'muzzle', label: 'Snout', path: ArtPath.oval(365, 232, 48, 38)),
      ColoringRegion(id: 'spot1', label: 'Spot 1', path: ArtPath.circle(595, 575, 34)),
      ColoringRegion(id: 'spot2', label: 'Spot 2', path: ArtPath.circle(705, 565, 32)),
      ColoringRegion(id: 'spot3', label: 'Spot 3', path: ArtPath.circle(650, 645, 28)),
      ColoringRegion(id: 'spot4', label: 'Neck Spot 1', path: ArtPath.circle(465, 365, 24)),
      ColoringRegion(id: 'spot5', label: 'Neck Spot 2', path: ArtPath.circle(485, 455, 24)),
    ],
    detailLines: [
      ColoringDetailLine(
        path: Path()
          ..moveTo(420, 145)
          ..lineTo(428, 168)
          ..moveTo(470, 145)
          ..lineTo(462, 168),
        strokeWidth: 8.0,
      ),
      ColoringDetailLine(path: ArtPath.circle(418, 198, 12), fill: true),
      ColoringDetailLine(path: ArtPath.smile(355, 245, 18, 12), strokeWidth: 6.0),
    ],
    previewPalette: const {
      'bg': Color(0xFFD6F3FF),
      'sun': Color(0xFFFFD60A),
      'savanna': Color(0xFF7ED957),
      'tree_branch': Color(0xFF8D5524),
      'leaf1': Color(0xFF2ECC40),
      'leaf2': Color(0xFF52B788),
      'leaf3': Color(0xFF2ECC40),
      'body': Color(0xFFFFD166),
      'neck': Color(0xFFFFD166),
      'head': Color(0xFFFFD166),
      'leg1': Color(0xFFFFD166),
      'leg2': Color(0xFFFFD166),
      'leg3': Color(0xFFFFD166),
      'leg4': Color(0xFFFFD166),
      'ear_l': Color(0xFFFFD166),
      'ear_r': Color(0xFFFFD166),
      'muzzle': Color(0xFFFFF3E2),
      'horn1': Color(0xFFC68B59),
      'horn2': Color(0xFFC68B59),
      'spot1': Color(0xFFC68B59),
      'spot2': Color(0xFFC68B59),
      'spot3': Color(0xFFC68B59),
      'spot4': Color(0xFFC68B59),
      'spot5': Color(0xFFC68B59),
    },
  );
}

ColoringObject _cozyPanda() {
  return ColoringObject(
    id: 'panda',
    title: 'Cozy Panda',
    category: 'Animals',
    cardColor: const Color(0xFFEAF7EE),
    regions: [
      ColoringRegion(id: 'bg', label: 'Forest Sky', path: ArtPath.rect(0, 0, 1000, 1000), drawOutline: false),
      ColoringRegion(id: 'hill', label: 'Grass', path: ArtPath.hill(785, 500, 740, 785)),
      ColoringRegion(id: 'bamboo1', label: 'Bamboo Bottom', path: ArtPath.rrect(745, 560, 785, 815, 12)),
      ColoringRegion(id: 'bamboo2', label: 'Bamboo Middle', path: ArtPath.rrect(745, 365, 785, 552, 12)),
      ColoringRegion(id: 'bamboo3', label: 'Bamboo Top', path: ArtPath.rrect(745, 175, 785, 358, 12)),
      ColoringRegion(id: 'b_leaf1', label: 'Bamboo Leaf 1', path: ArtPath.leaf(785, 330, 912, 275, 24)),
      ColoringRegion(id: 'b_leaf2', label: 'Bamboo Leaf 2', path: ArtPath.leaf(745, 260, 625, 200, 24)),
      ColoringRegion(id: 'b_leaf3', label: 'Bamboo Leaf 3', path: ArtPath.leaf(785, 495, 910, 455, 24)),
      ColoringRegion(id: 'ear_l', label: 'Left Ear', path: ArtPath.circle(325, 232, 62)),
      ColoringRegion(id: 'ear_r', label: 'Right Ear', path: ArtPath.circle(595, 232, 62)),
      ColoringRegion(id: 'body', label: 'Panda Body', path: ArtPath.oval(460, 645, 185, 175)),
      ColoringRegion(id: 'belly', label: 'White Belly', path: ArtPath.oval(460, 675, 126, 118)),
      ColoringRegion(id: 'arm_l', label: 'Left Arm', path: ArtPath.rotatedOval(315, 585, 56, 98, 0.45)),
      ColoringRegion(id: 'arm_r', label: 'Right Arm', path: ArtPath.rotatedOval(605, 585, 56, 98, -0.45)),
      ColoringRegion(id: 'foot_l', label: 'Left Foot', path: ArtPath.oval(345, 795, 68, 52)),
      ColoringRegion(id: 'foot_r', label: 'Right Foot', path: ArtPath.oval(575, 795, 68, 52)),
      ColoringRegion(id: 'head', label: 'Panda Head', path: ArtPath.oval(460, 365, 174, 148)),
      ColoringRegion(id: 'patch_l', label: 'Left Eye Patch', path: ArtPath.rotatedOval(386, 358, 46, 56, 0.25)),
      ColoringRegion(id: 'patch_r', label: 'Right Eye Patch', path: ArtPath.rotatedOval(534, 358, 46, 56, -0.25)),
      ColoringRegion(id: 'nose', label: 'Nose', path: ArtPath.oval(460, 412, 26, 18)),
      ColoringRegion(id: 'cheek_l', label: 'Left Cheek', path: ArtPath.circle(345, 422, 22)),
      ColoringRegion(id: 'cheek_r', label: 'Right Cheek', path: ArtPath.circle(575, 422, 22)),
    ],
    detailLines: [
      ColoringDetailLine(path: ArtPath.circle(390, 355, 12), fill: true, color: Colors.white),
      ColoringDetailLine(path: ArtPath.circle(530, 355, 12), fill: true, color: Colors.white),
      ColoringDetailLine(path: ArtPath.smile(460, 438, 26, 18), strokeWidth: 6.5),
    ],
    previewPalette: const {
      'bg': Color(0xFFE3F9EE),
      'hill': Color(0xFF7ED957),
      'bamboo1': Color(0xFF52B788),
      'bamboo2': Color(0xFF74C69D),
      'bamboo3': Color(0xFF52B788),
      'b_leaf1': Color(0xFF2ECC40),
      'b_leaf2': Color(0xFF2ECC40),
      'b_leaf3': Color(0xFF52B788),
      'head': Color(0xFFFFFFFF),
      'belly': Color(0xFFFFFFFF),
      'body': Color(0xFF2B2D42),
      'ear_l': Color(0xFF2B2D42),
      'ear_r': Color(0xFF2B2D42),
      'arm_l': Color(0xFF2B2D42),
      'arm_r': Color(0xFF2B2D42),
      'foot_l': Color(0xFF2B2D42),
      'foot_r': Color(0xFF2B2D42),
      'patch_l': Color(0xFF2B2D42),
      'patch_r': Color(0xFF2B2D42),
      'nose': Color(0xFF2B2D42),
      'cheek_l': Color(0xFFFFB3BA),
      'cheek_r': Color(0xFFFFB3BA),
    },
  );
}

ColoringObject _smilingWhale() {
  return ColoringObject(
    id: 'whale',
    title: 'Smiling Whale',
    category: 'Animals',
    cardColor: const Color(0xFFE5F4FF),
    regions: [
      ColoringRegion(id: 'bg', label: 'Sky', path: ArtPath.rect(0, 0, 1000, 1000), drawOutline: false),
      ColoringRegion(id: 'sun', label: 'Sun', path: ArtPath.circle(840, 140, 60)),
      ColoringRegion(id: 'spout_l', label: 'Water Spout L', path: ArtPath.teardrop(425, 295, 335, 165, 34)),
      ColoringRegion(id: 'spout_r', label: 'Water Spout R', path: ArtPath.teardrop(435, 295, 525, 165, 34)),
      ColoringRegion(id: 'tail_l', label: 'Tail Fin L', path: ArtPath.leaf(765, 555, 890, 445, 42)),
      ColoringRegion(id: 'tail_r', label: 'Tail Fin R', path: ArtPath.leaf(765, 555, 920, 585, 38)),
      ColoringRegion(
        id: 'whale',
        label: 'Whale Body',
        path: Path()
          ..moveTo(150, 555)
          ..cubicTo(150, 325, 565, 315, 655, 495)
          ..quadraticBezierTo(735, 535, 795, 545)
          ..quadraticBezierTo(745, 645, 635, 665)
          ..cubicTo(485, 710, 150, 710, 150, 555)
          ..close(),
      ),
      ColoringRegion(
        id: 'belly',
        label: 'Belly Stripes',
        path: Path()
          ..moveTo(155, 585)
          ..quadraticBezierTo(345, 580, 465, 675)
          ..quadraticBezierTo(285, 708, 155, 585)
          ..close(),
      ),
      ColoringRegion(id: 'fin', label: 'Fin', path: ArtPath.rotatedOval(495, 650, 78, 38, 0.4)),
      ColoringRegion(id: 'wave1', label: 'Back Sea', path: ArtPath.wave(725, 42, crests: 4)),
      ColoringRegion(id: 'wave2', label: 'Front Sea', path: ArtPath.wave(835, 46, crests: 3)),
    ],
    detailLines: [
      ColoringDetailLine(path: ArtPath.circle(295, 515, 16), fill: true),
      ColoringDetailLine(path: ArtPath.circle(290, 510, 5), fill: true, color: Colors.white),
      ColoringDetailLine(path: ArtPath.smile(235, 575, 48, 22), strokeWidth: 7.0),
    ],
    previewPalette: const {
      'bg': Color(0xFFDCF6FF),
      'sun': Color(0xFFFFD60A),
      'spout_l': Color(0xFF72EFDD),
      'spout_r': Color(0xFF72EFDD),
      'whale': Color(0xFF2E86FF),
      'tail_l': Color(0xFF2E86FF),
      'tail_r': Color(0xFF2E86FF),
      'fin': Color(0xFF5E9EFF),
      'belly': Color(0xFFE8FAFF),
      'wave1': Color(0xFF4CC9F0),
      'wave2': Color(0xFF00A8E8),
    },
  );
}

ColoringObject _friendlyOwl() {
  return ColoringObject(
    id: 'owl',
    title: 'Friendly Owl',
    category: 'Animals',
    cardColor: const Color(0xFFF3EEFF),
    regions: [
      ColoringRegion(id: 'bg', label: 'Night Sky', path: ArtPath.rect(0, 0, 1000, 1000), drawOutline: false),
      ColoringRegion(id: 'moon', label: 'Full Moon', path: ArtPath.circle(830, 155, 76)),
      ColoringRegion(id: 'star1', label: 'Star 1', path: ArtPath.star(165, 155, 38, 16)),
      ColoringRegion(id: 'star2', label: 'Star 2', path: ArtPath.star(245, 295, 30, 13)),
      ColoringRegion(id: 'branch', label: 'Tree Branch', path: ArtPath.rrect(55, 755, 945, 818, 28)),
      ColoringRegion(id: 'leaf1', label: 'Leaf 1', path: ArtPath.leaf(840, 760, 955, 675, 28)),
      ColoringRegion(id: 'leaf2', label: 'Leaf 2', path: ArtPath.leaf(150, 760, 65, 685, 26)),
      ColoringRegion(id: 'tuft_l', label: 'Left Tuft', path: ArtPath.polygon([const Offset(345, 285), const Offset(305, 165), const Offset(435, 245)])),
      ColoringRegion(id: 'tuft_r', label: 'Right Tuft', path: ArtPath.polygon([const Offset(655, 285), const Offset(695, 165), const Offset(565, 245)])),
      ColoringRegion(id: 'wing_l', label: 'Left Wing', path: ArtPath.rotatedOval(282, 545, 78, 155, 0.2)),
      ColoringRegion(id: 'wing_r', label: 'Right Wing', path: ArtPath.rotatedOval(718, 545, 78, 155, -0.2)),
      ColoringRegion(id: 'body', label: 'Owl Body', path: ArtPath.oval(500, 515, 205, 255)),
      ColoringRegion(id: 'belly', label: 'Feathered Belly', path: ArtPath.oval(500, 610, 134, 138)),
      ColoringRegion(id: 'eye_ring_l', label: 'Left Eye Ring', path: ArtPath.circle(418, 395, 74)),
      ColoringRegion(id: 'eye_ring_r', label: 'Right Eye Ring', path: ArtPath.circle(582, 395, 74)),
      ColoringRegion(id: 'beak', label: 'Beak', path: ArtPath.polygon([const Offset(468, 442), const Offset(532, 442), const Offset(500, 505)])),
      ColoringRegion(id: 'claw_l', label: 'Left Foot', path: ArtPath.oval(425, 768, 42, 24)),
      ColoringRegion(id: 'claw_r', label: 'Right Foot', path: ArtPath.oval(575, 768, 42, 24)),
    ],
    detailLines: [
      ColoringDetailLine(path: ArtPath.circle(422, 395, 26), fill: true),
      ColoringDetailLine(path: ArtPath.circle(578, 395, 26), fill: true),
      ColoringDetailLine(path: ArtPath.circle(414, 386, 9), fill: true, color: Colors.white),
      ColoringDetailLine(path: ArtPath.circle(570, 386, 9), fill: true, color: Colors.white),
    ],
    previewPalette: const {
      'bg': Color(0xFF312E6B),
      'moon': Color(0xFFFFF3B0),
      'star1': Color(0xFFFFD60A),
      'star2': Color(0xFFFFD60A),
      'branch': Color(0xFF8D5524),
      'leaf1': Color(0xFF52B788),
      'leaf2': Color(0xFF52B788),
      'body': Color(0xFF9C6644),
      'tuft_l': Color(0xFF7F4F24),
      'tuft_r': Color(0xFF7F4F24),
      'wing_l': Color(0xFF7F4F24),
      'wing_r': Color(0xFF7F4F24),
      'belly': Color(0xFFFFF3E2),
      'eye_ring_l': Color(0xFFFFE66D),
      'eye_ring_r': Color(0xFFFFE66D),
      'beak': Color(0xFFFF8C00),
      'claw_l': Color(0xFFFF8C00),
      'claw_r': Color(0xFFFF8C00),
    },
  );
}

ColoringObject _busyHoneybee() {
  return ColoringObject(
    id: 'honeybee',
    title: 'Busy Honeybee',
    category: 'Animals',
    cardColor: const Color(0xFFFFF9DA),
    regions: [
      ColoringRegion(id: 'bg', label: 'Sky', path: ArtPath.rect(0, 0, 1000, 1000), drawOutline: false),
      ColoringRegion(id: 'sun', label: 'Sun', path: ArtPath.circle(845, 138, 60)),
      ColoringRegion(id: 'hex1', label: 'Honeycomb 1', path: ArtPath.regularPolygon(150, 795, 62, 6)),
      ColoringRegion(id: 'hex2', label: 'Honeycomb 2', path: ArtPath.regularPolygon(260, 855, 62, 6)),
      ColoringRegion(id: 'hex3', label: 'Honeycomb 3', path: ArtPath.regularPolygon(260, 735, 62, 6)),
      ColoringRegion(id: 'wing_l', label: 'Left Wing', path: ArtPath.rotatedOval(440, 310, 96, 128, -0.35)),
      ColoringRegion(id: 'wing_r', label: 'Right Wing', path: ArtPath.rotatedOval(595, 310, 96, 128, 0.35)),
      ColoringRegion(id: 'body', label: 'Bee Body', path: ArtPath.oval(535, 535, 225, 148)),
      ColoringRegion(id: 'stripe1', label: 'Stripe 1', path: ArtPath.rrect(445, 392, 505, 678, 22)),
      ColoringRegion(id: 'stripe2', label: 'Stripe 2', path: ArtPath.rrect(565, 394, 625, 676, 22)),
      ColoringRegion(id: 'head', label: 'Bee Head', path: ArtPath.circle(325, 495, 108)),
      ColoringRegion(id: 'cheek', label: 'Cheek', path: ArtPath.circle(315, 535, 24)),
      ColoringRegion(id: 'ant1', label: 'Antenna Tip 1', path: ArtPath.circle(235, 305, 24)),
      ColoringRegion(id: 'ant2', label: 'Antenna Tip 2', path: ArtPath.circle(335, 290, 24)),
    ],
    detailLines: [
      ColoringDetailLine(
        path: Path()
          ..moveTo(285, 398)
          ..quadraticBezierTo(255, 350, 240, 326)
          ..moveTo(335, 392)
          ..quadraticBezierTo(340, 340, 335, 312),
        strokeWidth: 7.5,
      ),
      ColoringDetailLine(path: ArtPath.circle(292, 478, 15), fill: true),
      ColoringDetailLine(path: ArtPath.smile(272, 526, 24, 16), strokeWidth: 6.5),
    ],
    previewPalette: const {
      'bg': Color(0xFFD8F4FF),
      'sun': Color(0xFFFFD60A),
      'hex1': Color(0xFFFFB703),
      'hex2': Color(0xFFFFD166),
      'hex3': Color(0xFFFFC300),
      'wing_l': Color(0xFFE8FAFF),
      'wing_r': Color(0xFFE8FAFF),
      'body': Color(0xFFFFD60A),
      'head': Color(0xFFFFE119),
      'stripe1': Color(0xFF2B2D42),
      'stripe2': Color(0xFF2B2D42),
      'cheek': Color(0xFFFF9EBB),
      'ant1': Color(0xFFFF8C00),
      'ant2': Color(0xFFFF8C00),
    },
  );
}

ColoringObject _proudPeacock() {
  final feathers = <ColoringRegion>[];
  final spots = <ColoringRegion>[];
  const cx = 500.0;
  const cy = 635.0;
  for (var i = 0; i < 7; i++) {
    final angle = -math.pi + 0.35 + i * ((math.pi - 0.7) / 6);
    final fx = cx + math.cos(angle) * 245;
    final fy = cy + math.sin(angle) * 245;
    feathers.add(
      ColoringRegion(
        id: 'feather_$i',
        label: 'Feather ${i + 1}',
        path: ArtPath.rotatedOval(fx, fy, 175, 58, angle),
      ),
    );
    final sx = cx + math.cos(angle) * 340;
    final sy = cy + math.sin(angle) * 340;
    spots.add(
      ColoringRegion(
        id: 'fspot_$i',
        label: 'Feather Jewel ${i + 1}',
        path: ArtPath.circle(sx, sy, 34),
      ),
    );
  }

  return ColoringObject(
    id: 'peacock',
    title: 'Proud Peacock',
    category: 'Animals',
    cardColor: const Color(0xFFE4FAF5),
    regions: [
      ColoringRegion(id: 'bg', label: 'Sky', path: ArtPath.rect(0, 0, 1000, 1000), drawOutline: false),
      ColoringRegion(id: 'grass', label: 'Garden', path: ArtPath.hill(795, 500, 755, 795)),
      ...feathers,
      ...spots,
      ColoringRegion(id: 'body', label: 'Peacock Body', path: ArtPath.oval(500, 665, 112, 136)),
      ColoringRegion(id: 'neck', label: 'Neck', path: ArtPath.rrect(462, 435, 538, 590, 32)),
      ColoringRegion(id: 'head', label: 'Head', path: ArtPath.circle(500, 405, 62)),
      ColoringRegion(id: 'crown1', label: 'Crown 1', path: ArtPath.circle(472, 315, 14)),
      ColoringRegion(id: 'crown2', label: 'Crown 2', path: ArtPath.circle(500, 305, 14)),
      ColoringRegion(id: 'crown3', label: 'Crown 3', path: ArtPath.circle(528, 315, 14)),
      ColoringRegion(id: 'beak', label: 'Beak', path: ArtPath.polygon([const Offset(480, 418), const Offset(520, 418), const Offset(500, 456)])),
    ],
    detailLines: [
      ColoringDetailLine(path: ArtPath.circle(476, 398, 9), fill: true),
      ColoringDetailLine(path: ArtPath.circle(524, 398, 9), fill: true),
    ],
    previewPalette: const {
      'bg': Color(0xFFFFF8E8),
      'grass': Color(0xFF7ED957),
      'body': Color(0xFF2E86FF),
      'neck': Color(0xFF2E86FF),
      'head': Color(0xFF00A8E8),
      'beak': Color(0xFFFFB703),
      'crown1': Color(0xFFFFD60A),
      'crown2': Color(0xFFFFD60A),
      'crown3': Color(0xFFFFD60A),
      'feather_0': Color(0xFF2ECC40),
      'feather_1': Color(0xFF00C2CB),
      'feather_2': Color(0xFF2ECC40),
      'feather_3': Color(0xFF00C2CB),
      'feather_4': Color(0xFF2ECC40),
      'feather_5': Color(0xFF00C2CB),
      'feather_6': Color(0xFF2ECC40),
      'fspot_0': Color(0xFFAF52DE),
      'fspot_1': Color(0xFFFFD60A),
      'fspot_2': Color(0xFFFF4D94),
      'fspot_3': Color(0xFFFFD60A),
      'fspot_4': Color(0xFFFF4D94),
      'fspot_5': Color(0xFFFFD60A),
      'fspot_6': Color(0xFFAF52DE),
    },
  );
}

ColoringObject _fluffySheep() {
  return ColoringObject(
    id: 'sheep',
    title: 'Fluffy Sheep',
    category: 'Animals',
    cardColor: const Color(0xFFF0FAEE),
    regions: [
      ColoringRegion(id: 'bg', label: 'Sky', path: ArtPath.rect(0, 0, 1000, 1000), drawOutline: false),
      ColoringRegion(id: 'sun', label: 'Sun', path: ArtPath.circle(845, 138, 62)),
      ColoringRegion(id: 'hill', label: 'Green Hill', path: ArtPath.hill(755, 500, 705, 760)),
      ColoringRegion(id: 'leg1', label: 'Leg 1', path: ArtPath.rrect(365, 650, 420, 815, 22)),
      ColoringRegion(id: 'leg2', label: 'Leg 2', path: ArtPath.rrect(445, 650, 500, 815, 22)),
      ColoringRegion(id: 'leg3', label: 'Leg 3', path: ArtPath.rrect(580, 650, 635, 815, 22)),
      ColoringRegion(id: 'leg4', label: 'Leg 4', path: ArtPath.rrect(655, 650, 710, 815, 22)),
      ColoringRegion(id: 'wool1', label: 'Wool Puff 1', path: ArtPath.circle(445, 475, 115)),
      ColoringRegion(id: 'wool2', label: 'Wool Puff 2', path: ArtPath.circle(575, 455, 122)),
      ColoringRegion(id: 'wool3', label: 'Wool Puff 3', path: ArtPath.circle(685, 535, 112)),
      ColoringRegion(id: 'wool4', label: 'Wool Puff 4', path: ArtPath.circle(555, 595, 128)),
      ColoringRegion(id: 'wool5', label: 'Wool Puff 5', path: ArtPath.circle(425, 585, 118)),
      ColoringRegion(id: 'ear_l', label: 'Left Ear', path: ArtPath.rotatedOval(215, 445, 56, 26, -0.4)),
      ColoringRegion(id: 'ear_r', label: 'Right Ear', path: ArtPath.rotatedOval(385, 445, 56, 26, 0.4)),
      ColoringRegion(id: 'head', label: 'Sheep Face', path: ArtPath.oval(300, 488, 96, 108)),
      ColoringRegion(id: 'top_wool', label: 'Fluffy Top', path: ArtPath.circle(300, 385, 56)),
    ],
    detailLines: [
      ColoringDetailLine(path: ArtPath.circle(266, 476, 12), fill: true),
      ColoringDetailLine(path: ArtPath.circle(334, 476, 12), fill: true),
      ColoringDetailLine(path: ArtPath.smile(300, 524, 24, 16), strokeWidth: 6.5),
    ],
    previewPalette: const {
      'bg': Color(0xFFCAE9FF),
      'sun': Color(0xFFFFD60A),
      'hill': Color(0xFF7ED957),
      'wool1': Color(0xFFFFFFFF),
      'wool2': Color(0xFFFFFFFF),
      'wool3': Color(0xFFFFFFFF),
      'wool4': Color(0xFFFFFFFF),
      'wool5': Color(0xFFFFFFFF),
      'top_wool': Color(0xFFFFFFFF),
      'head': Color(0xFFFAD4B4),
      'ear_l': Color(0xFFE5989B),
      'ear_r': Color(0xFFE5989B),
      'leg1': Color(0xFF6D6875),
      'leg2': Color(0xFF6D6875),
      'leg3': Color(0xFF6D6875),
      'leg4': Color(0xFF6D6875),
    },
  );
}

ColoringObject _littleDuckling() {
  return ColoringObject(
    id: 'duckling',
    title: 'Little Duckling',
    category: 'Animals',
    cardColor: const Color(0xFFFFFBE0),
    regions: [
      ColoringRegion(id: 'bg', label: 'Sky', path: ArtPath.rect(0, 0, 1000, 1000), drawOutline: false),
      ColoringRegion(id: 'sun', label: 'Sun', path: ArtPath.circle(145, 145, 60)),
      ColoringRegion(id: 'lilypad', label: 'Lily Pad', path: ArtPath.oval(815, 765, 125, 44)),
      ColoringRegion(id: 'lotus', label: 'Lotus Flower', path: ArtPath.star(815, 725, 58, 32, points: 6)),
      ColoringRegion(id: 'body', label: 'Duck Body', path: ArtPath.oval(475, 595, 215, 152)),
      ColoringRegion(id: 'wing', label: 'Wing', path: ArtPath.rotatedOval(505, 605, 118, 72, -0.15)),
      ColoringRegion(id: 'head', label: 'Duck Head', path: ArtPath.circle(345, 368, 128)),
      ColoringRegion(id: 'tuft', label: 'Hair Tuft', path: ArtPath.leaf(345, 245, 385, 175, 24)),
      ColoringRegion(id: 'beak', label: 'Beak', path: ArtPath.oval(205, 405, 68, 32)),
      ColoringRegion(id: 'cheek', label: 'Cheek', path: ArtPath.circle(335, 425, 24)),
      ColoringRegion(id: 'pond1', label: 'Pond Water', path: ArtPath.wave(710, 36, crests: 4)),
      ColoringRegion(id: 'pond2', label: 'Front Ripple', path: ArtPath.wave(835, 38, crests: 3)),
    ],
    detailLines: [
      ColoringDetailLine(path: ArtPath.circle(305, 355, 16), fill: true),
      ColoringDetailLine(path: ArtPath.circle(300, 350, 5), fill: true, color: Colors.white),
    ],
    previewPalette: const {
      'bg': Color(0xFFD8F3FF),
      'sun': Color(0xFFFFD60A),
      'body': Color(0xFFFFE119),
      'head': Color(0xFFFFE119),
      'tuft': Color(0xFFFFE119),
      'wing': Color(0xFFFFCA3A),
      'beak': Color(0xFFFF8C00),
      'cheek': Color(0xFFFF9EBB),
      'lilypad': Color(0xFF2ECC40),
      'lotus': Color(0xFFFF6B9D),
      'pond1': Color(0xFF4CC9F0),
      'pond2': Color(0xFF2E86FF),
    },
  );
}

ColoringObject _happyCrab() {
  return ColoringObject(
    id: 'crab',
    title: 'Happy Crab',
    category: 'Animals',
    cardColor: const Color(0xFFFFEFEA),
    regions: [
      ColoringRegion(id: 'bg', label: 'Sky', path: ArtPath.rect(0, 0, 1000, 1000), drawOutline: false),
      ColoringRegion(id: 'sea', label: 'Ocean', path: ArtPath.wave(470, 32, crests: 4)),
      ColoringRegion(id: 'sand', label: 'Sandy Beach', path: ArtPath.hill(630, 500, 580, 635)),
      ColoringRegion(id: 'claw_l', label: 'Left Claw', path: ArtPath.circle(265, 345, 76)),
      ColoringRegion(id: 'claw_r', label: 'Right Claw', path: ArtPath.circle(735, 345, 76)),
      ColoringRegion(id: 'arm_l', label: 'Left Arm', path: ArtPath.rotatedRRect(320, 475, 42, 130, 18, -0.45)),
      ColoringRegion(id: 'arm_r', label: 'Right Arm', path: ArtPath.rotatedRRect(680, 475, 42, 130, 18, 0.45)),
      ColoringRegion(id: 'leg_l1', label: 'Left Leg 1', path: ArtPath.rotatedRRect(265, 650, 128, 34, 16, -0.3)),
      ColoringRegion(id: 'leg_l2', label: 'Left Leg 2', path: ArtPath.rotatedRRect(295, 725, 128, 34, 16, -0.55)),
      ColoringRegion(id: 'leg_r1', label: 'Right Leg 1', path: ArtPath.rotatedRRect(735, 650, 128, 34, 16, 0.3)),
      ColoringRegion(id: 'leg_r2', label: 'Right Leg 2', path: ArtPath.rotatedRRect(705, 725, 128, 34, 16, 0.55)),
      ColoringRegion(id: 'body', label: 'Crab Shell', path: ArtPath.oval(500, 605, 198, 138)),
      ColoringRegion(id: 'belly', label: 'Crab Belly', path: ArtPath.oval(500, 645, 125, 75)),
      ColoringRegion(id: 'eye_l', label: 'Left Eye', path: ArtPath.circle(425, 435, 38)),
      ColoringRegion(id: 'eye_r', label: 'Right Eye', path: ArtPath.circle(575, 435, 38)),
      ColoringRegion(id: 'starfish', label: 'Starfish', path: ArtPath.star(835, 845, 68, 30)),
    ],
    detailLines: [
      ColoringDetailLine(
        path: Path()
          ..moveTo(435, 475)
          ..lineTo(445, 505)
          ..moveTo(565, 475)
          ..lineTo(555, 505),
        strokeWidth: 9.0,
      ),
      ColoringDetailLine(path: ArtPath.circle(425, 435, 15), fill: true),
      ColoringDetailLine(path: ArtPath.circle(575, 435, 15), fill: true),
      ColoringDetailLine(path: ArtPath.smile(500, 588, 54, 30), strokeWidth: 7.5),
    ],
    previewPalette: const {
      'bg': Color(0xFFD6F3FF),
      'sea': Color(0xFF4CC9F0),
      'sand': Color(0xFFFFE6A7),
      'body': Color(0xFFFF595E),
      'belly': Color(0xFFFFB3BA),
      'claw_l': Color(0xFFFF3B30),
      'claw_r': Color(0xFFFF3B30),
      'arm_l': Color(0xFFFF595E),
      'arm_r': Color(0xFFFF595E),
      'leg_l1': Color(0xFFFF595E),
      'leg_l2': Color(0xFFFF595E),
      'leg_r1': Color(0xFFFF595E),
      'leg_r2': Color(0xFFFF595E),
      'eye_l': Color(0xFFFFFFFF),
      'eye_r': Color(0xFFFFFFFF),
      'starfish': Color(0xFFFFB703),
    },
  );
}

ColoringObject _cozySnail() {
  return ColoringObject(
    id: 'snail',
    title: 'Cozy Snail',
    category: 'Animals',
    cardColor: const Color(0xFFF3F8E6),
    regions: [
      ColoringRegion(id: 'bg', label: 'Garden', path: ArtPath.rect(0, 0, 1000, 1000), drawOutline: false),
      ColoringRegion(id: 'ground', label: 'Grass', path: ArtPath.hill(755, 500, 720, 755)),
      ColoringRegion(id: 'shell_outer', label: 'Shell Outer', path: ArtPath.circle(435, 520, 215)),
      ColoringRegion(id: 'shell_mid', label: 'Shell Ring', path: ArtPath.circle(435, 520, 142)),
      ColoringRegion(id: 'shell_in', label: 'Shell Swirl', path: ArtPath.circle(435, 520, 72)),
      ColoringRegion(
        id: 'body',
        label: 'Snail Body',
        path: Path()
          ..moveTo(195, 745)
          ..quadraticBezierTo(525, 765, 815, 742)
          ..cubicTo(865, 735, 875, 555, 795, 525)
          ..cubicTo(725, 505, 695, 595, 665, 655)
          ..quadraticBezierTo(445, 685, 225, 685)
          ..quadraticBezierTo(155, 712, 195, 745)
          ..close(),
      ),
      ColoringRegion(id: 'eye_l', label: 'Left Eye', path: ArtPath.circle(748, 385, 34)),
      ColoringRegion(id: 'eye_r', label: 'Right Eye', path: ArtPath.circle(835, 385, 34)),
      ColoringRegion(id: 'flower', label: 'Little Flower', path: ArtPath.star(165, 845, 52, 26, points: 6)),
    ],
    detailLines: [
      ColoringDetailLine(
        path: Path()
          ..moveTo(762, 420)
          ..lineTo(775, 525)
          ..moveTo(826, 420)
          ..lineTo(815, 525),
        strokeWidth: 8.5,
      ),
      ColoringDetailLine(path: ArtPath.circle(748, 385, 13), fill: true),
      ColoringDetailLine(path: ArtPath.circle(835, 385, 13), fill: true),
      ColoringDetailLine(path: ArtPath.smile(795, 610, 28, 16), strokeWidth: 6.5),
    ],
    previewPalette: const {
      'bg': Color(0xFFE3F8FF),
      'ground': Color(0xFF7ED957),
      'body': Color(0xFFFFD166),
      'shell_outer': Color(0xFFFF8FAB),
      'shell_mid': Color(0xFFAF52DE),
      'shell_in': Color(0xFF4CC9F0),
      'eye_l': Color(0xFFFFFFFF),
      'eye_r': Color(0xFFFFFFFF),
      'flower': Color(0xFFFFD60A),
    },
  );
}
