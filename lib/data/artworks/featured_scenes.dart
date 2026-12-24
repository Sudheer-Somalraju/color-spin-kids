import 'package:material_ui/material_ui.dart';

import '../../domain/models/coloring_object.dart';
import 'artwork_path_helpers.dart';

/// The 6 signature joyful, non-cruel scenes specially crafted for kids!
List<ColoringObject> buildFeaturedScenes() {
  return [
    _elephantEatingSugarcane(),
    _bunnyEatingCarrot(),
    _horseGrazingGrass(),
    _dolphinJumpingWater(),
    _kidsSwingFlyingKite(),
    _appleFallingFromTree(),
  ];
}

// 1. Gentle Elephant Eating Sugarcane
ColoringObject _elephantEatingSugarcane() {
  final bg = ArtPath.rect(0, 0, 1000, 1000);
  final meadow = ArtPath.hill(770, 500, 720, 775);

  // Cute round elephant body facing right toward sugarcane stalk
  final body = ArtPath.oval(435, 575, 210, 165);
  final backLeg1 = ArtPath.rrect(265, 675, 345, 835, 34);
  final backLeg2 = ArtPath.rrect(355, 685, 435, 845, 34);
  final frontLeg1 = ArtPath.rrect(470, 685, 550, 845, 34);
  final frontLeg2 = ArtPath.rrect(552, 675, 628, 835, 34);

  // Gentle curved tail with tuft
  final tail = Path()
    ..moveTo(232, 565)
    ..quadraticBezierTo(165, 595, 178, 665);
  final tailTuft = ArtPath.oval(178, 680, 18, 26);

  // Friendly head + big soft ear + cheerful curled trunk holding sugarcane
  final head = ArtPath.circle(605, 415, 128);
  final ear = Path()
    ..moveTo(540, 325)
    ..cubicTo(415, 275, 365, 425, 428, 520)
    ..cubicTo(482, 565, 558, 520, 562, 438)
    ..close();
  final innerEar = Path()
    ..moveTo(525, 355)
    ..cubicTo(445, 328, 412, 428, 452, 488)
    ..cubicTo(488, 520, 535, 490, 538, 435)
    ..close();

  final trunk = Path()
    ..moveTo(695, 412)
    ..cubicTo(765, 425, 805, 485, 792, 555)
    ..cubicTo(780, 608, 725, 616, 705, 578)
    ..cubicTo(692, 552, 718, 535, 738, 552)
    ..cubicTo(750, 562, 756, 540, 745, 512)
    ..cubicTo(728, 478, 695, 476, 655, 485)
    ..close();

  final blanket = Path()
    ..moveTo(325, 438)
    ..quadraticBezierTo(435, 412, 535, 445)
    ..lineTo(525, 555)
    ..quadraticBezierTo(430, 588, 330, 552)
    ..close();

  // Tall leafy sugarcane segments held in trunk!
  final caneSeg1 = ArtPath.rotatedRRect(788, 715, 34, 128, 12, -0.06);
  final caneSeg2 = ArtPath.rotatedRRect(796, 592, 34, 128, 12, -0.06);
  final caneSeg3 = ArtPath.rotatedRRect(804, 468, 34, 128, 12, -0.06);
  final caneSeg4 = ArtPath.rotatedRRect(812, 344, 34, 126, 12, -0.06);
  final caneLeaf1 = ArtPath.leaf(812, 290, 935, 220, 34);
  final caneLeaf2 = ArtPath.leaf(804, 320, 695, 235, 32);
  final caneLeaf3 = ArtPath.leaf(816, 285, 888, 155, 28);

  final cheek = ArtPath.circle(645, 446, 22);
  final eye = ArtPath.circle(645, 392, 16);
  final eyeShine = ArtPath.circle(641, 387, 5);
  final smile = ArtPath.smile(672, 462, 22, 16);

  return ColoringObject(
    id: 'elephant_sugarcane',
    title: 'Elephant & Sugarcane',
    category: 'Animals',
    cardColor: const Color(0xFFE7F7F4),
    regions: [
      ColoringRegion(id: 'bg', label: 'Sky', path: bg, drawOutline: false),
      ColoringRegion(id: 'sun', label: 'Sun', path: ArtPath.circle(135, 130, 62)),
      ColoringRegion(id: 'cloud', label: 'Cloud', path: ArtPath.cloud(375, 125, 0.78)),
      ColoringRegion(id: 'meadow', label: 'Grass', path: meadow),
      ColoringRegion(id: 'back_leg1', label: 'Back Leg', path: backLeg1),
      ColoringRegion(id: 'front_leg2', label: 'Front Leg', path: frontLeg2),
      ColoringRegion(id: 'tail_tuft', label: 'Tail Tuft', path: tailTuft),
      ColoringRegion(id: 'body', label: 'Elephant Body', path: body),
      ColoringRegion(id: 'back_leg2', label: 'Left Leg', path: backLeg2),
      ColoringRegion(id: 'front_leg1', label: 'Right Leg', path: frontLeg1),
      ColoringRegion(id: 'blanket', label: 'Pretty Blanket', path: blanket),
      ColoringRegion(id: 'cane_leaf1', label: 'Leaf 1', path: caneLeaf1),
      ColoringRegion(id: 'cane_leaf2', label: 'Leaf 2', path: caneLeaf2),
      ColoringRegion(id: 'cane_leaf3', label: 'Leaf 3', path: caneLeaf3),
      ColoringRegion(id: 'cane1', label: 'Sugarcane 1', path: caneSeg1),
      ColoringRegion(id: 'cane2', label: 'Sugarcane 2', path: caneSeg2),
      ColoringRegion(id: 'cane3', label: 'Sugarcane 3', path: caneSeg3),
      ColoringRegion(id: 'cane4', label: 'Sugarcane 4', path: caneSeg4),
      ColoringRegion(id: 'head', label: 'Head', path: head),
      ColoringRegion(id: 'trunk', label: 'Trunk', path: trunk),
      ColoringRegion(id: 'ear', label: 'Big Ear', path: ear),
      ColoringRegion(id: 'inner_ear', label: 'Inner Ear', path: innerEar),
      ColoringRegion(id: 'cheek', label: 'Rosy Cheek', path: cheek),
    ],
    detailLines: [
      ColoringDetailLine(path: tail, strokeWidth: 9.0),
      ColoringDetailLine(path: eye, fill: true),
      ColoringDetailLine(path: eyeShine, fill: true, color: Colors.white),
      ColoringDetailLine(path: smile, strokeWidth: 6.5),
    ],
    previewPalette: const {
      'bg': Color(0xFFD6F3FF),
      'sun': Color(0xFFFFD60A),
      'cloud': Color(0xFFFFFFFF),
      'meadow': Color(0xFF7ED957),
      'body': Color(0xFFA2B5CD),
      'head': Color(0xFFAEC0D6),
      'trunk': Color(0xFFAEC0D6),
      'ear': Color(0xFF93A7C2),
      'inner_ear': Color(0xFFFFC8DD),
      'back_leg1': Color(0xFF8FA3BD),
      'back_leg2': Color(0xFFA2B5CD),
      'front_leg1': Color(0xFFA2B5CD),
      'front_leg2': Color(0xFF8FA3BD),
      'tail_tuft': Color(0xFF6D7B91),
      'blanket': Color(0xFFFFB703),
      'cheek': Color(0xFFFF9EBB),
      'cane1': Color(0xFF95D5B2),
      'cane2': Color(0xFF74C69D),
      'cane3': Color(0xFF95D5B2),
      'cane4': Color(0xFF74C69D),
      'cane_leaf1': Color(0xFF2ECC40),
      'cane_leaf2': Color(0xFF52B788),
      'cane_leaf3': Color(0xFF2ECC40),
    },
  );
}

// 2. Cute Bunny Eating Carrot
ColoringObject _bunnyEatingCarrot() {
  final bg = ArtPath.rect(0, 0, 1000, 1000);
  final meadow = ArtPath.hill(785, 500, 735, 785);

  final tail = ArtPath.circle(285, 675, 56);
  final body = ArtPath.oval(455, 650, 165, 162);
  final belly = ArtPath.oval(485, 670, 96, 112);

  final leftEar = ArtPath.rotatedOval(418, 222, 48, 138, -0.22);
  final leftEarIn = ArtPath.rotatedOval(420, 228, 24, 96, -0.22);
  final rightEar = ArtPath.rotatedOval(538, 218, 48, 138, 0.22);
  final rightEarIn = ArtPath.rotatedOval(536, 224, 24, 96, 0.22);

  final head = ArtPath.oval(482, 410, 145, 132);
  final cheekL = ArtPath.circle(395, 445, 24);
  final cheekR = ArtPath.circle(568, 445, 24);
  final nose = ArtPath.oval(485, 428, 22, 16);

  // Crunchy orange carrot held right up to bunny's mouth!
  final carrotBody = Path()
    ..moveTo(575, 472)
    ..quadraticBezierTo(652, 462, 682, 512)
    ..lineTo(548, 692)
    ..quadraticBezierTo(525, 712, 516, 680)
    ..close();
  final carrotLeaf1 = ArtPath.leaf(638, 480, 738, 375, 30);
  final carrotLeaf2 = ArtPath.leaf(658, 495, 795, 452, 28);
  final carrotLeaf3 = ArtPath.leaf(622, 470, 668, 342, 26);

  final leftPaw = ArtPath.rotatedOval(482, 578, 52, 34, 0.35);
  final rightPaw = ArtPath.rotatedOval(585, 580, 52, 34, -0.35);
  final footL = ArtPath.oval(372, 808, 66, 36);
  final footR = ArtPath.oval(535, 808, 66, 36);

  final eyeL = ArtPath.circle(432, 384, 15);
  final eyeR = ArtPath.circle(534, 384, 15);
  final carrotLines = Path()
    ..moveTo(598, 535)
    ..lineTo(632, 548)
    ..moveTo(570, 585)
    ..lineTo(604, 598)
    ..moveTo(548, 632)
    ..lineTo(575, 642);
  final mouth = Path()
    ..moveTo(464, 452)
    ..quadraticBezierTo(485, 474, 506, 452);

  return ColoringObject(
    id: 'bunny_carrot',
    title: 'Bunny & Carrot',
    category: 'Animals',
    cardColor: const Color(0xFFFFF2E6),
    regions: [
      ColoringRegion(id: 'bg', label: 'Sky', path: bg, drawOutline: false),
      ColoringRegion(id: 'sun', label: 'Sun', path: ArtPath.circle(845, 138, 60)),
      ColoringRegion(id: 'cloud', label: 'Cloud', path: ArtPath.cloud(195, 145, 0.78)),
      ColoringRegion(id: 'meadow', label: 'Meadow', path: meadow),
      ColoringRegion(id: 'tail', label: 'Fluffy Tail', path: tail),
      ColoringRegion(id: 'left_ear', label: 'Left Ear', path: leftEar),
      ColoringRegion(id: 'left_ear_in', label: 'Left Inner Ear', path: leftEarIn),
      ColoringRegion(id: 'right_ear', label: 'Right Ear', path: rightEar),
      ColoringRegion(id: 'right_ear_in', label: 'Right Inner Ear', path: rightEarIn),
      ColoringRegion(id: 'body', label: 'Bunny Body', path: body),
      ColoringRegion(id: 'belly', label: 'Soft Belly', path: belly),
      ColoringRegion(id: 'foot_l', label: 'Left Foot', path: footL),
      ColoringRegion(id: 'foot_r', label: 'Right Foot', path: footR),
      ColoringRegion(id: 'head', label: 'Bunny Head', path: head),
      ColoringRegion(id: 'cheek_l', label: 'Left Cheek', path: cheekL),
      ColoringRegion(id: 'cheek_r', label: 'Right Cheek', path: cheekR),
      ColoringRegion(id: 'nose', label: 'Pink Nose', path: nose),
      ColoringRegion(id: 'leaf1', label: 'Carrot Leaf 1', path: carrotLeaf1),
      ColoringRegion(id: 'leaf2', label: 'Carrot Leaf 2', path: carrotLeaf2),
      ColoringRegion(id: 'leaf3', label: 'Carrot Leaf 3', path: carrotLeaf3),
      ColoringRegion(id: 'carrot', label: 'Carrot', path: carrotBody),
      ColoringRegion(id: 'paw_l', label: 'Left Paw', path: leftPaw),
      ColoringRegion(id: 'paw_r', label: 'Right Paw', path: rightPaw),
    ],
    detailLines: [
      ColoringDetailLine(path: eyeL, fill: true),
      ColoringDetailLine(path: eyeR, fill: true),
      ColoringDetailLine(path: ArtPath.circle(427, 378, 5), fill: true, color: Colors.white),
      ColoringDetailLine(path: ArtPath.circle(529, 378, 5), fill: true, color: Colors.white),
      ColoringDetailLine(path: mouth, strokeWidth: 6.5),
      ColoringDetailLine(path: carrotLines, strokeWidth: 5.5),
    ],
    previewPalette: const {
      'bg': Color(0xFFE3F8FF),
      'sun': Color(0xFFFFD60A),
      'cloud': Color(0xFFFFFFFF),
      'meadow': Color(0xFF7ED957),
      'body': Color(0xFFFFF8F0),
      'head': Color(0xFFFFF8F0),
      'belly': Color(0xFFFFEFE0),
      'tail': Color(0xFFFFFFFF),
      'left_ear': Color(0xFFFFF8F0),
      'right_ear': Color(0xFFFFF8F0),
      'left_ear_in': Color(0xFFFFB3BA),
      'right_ear_in': Color(0xFFFFB3BA),
      'cheek_l': Color(0xFFFFC8DD),
      'cheek_r': Color(0xFFFFC8DD),
      'nose': Color(0xFFFF6B9D),
      'carrot': Color(0xFFFF8C00),
      'leaf1': Color(0xFF2ECC40),
      'leaf2': Color(0xFF52B788),
      'leaf3': Color(0xFF2ECC40),
      'paw_l': Color(0xFFFFF8F0),
      'paw_r': Color(0xFFFFF8F0),
      'foot_l': Color(0xFFFFF8F0),
      'foot_r': Color(0xFFFFF8F0),
    },
  );
}

// 3. Peaceful Horse Grazing on Grass
ColoringObject _horseGrazingGrass() {
  final bg = ArtPath.rect(0, 0, 1000, 1000);
  final pasture = ArtPath.hill(740, 480, 690, 745);

  // Fence rails in background
  final fencePost1 = ArtPath.rrect(88, 560, 126, 755, 8);
  final fencePost2 = ArtPath.rrect(874, 560, 912, 755, 8);
  final fenceRail = ArtPath.rrect(70, 622, 930, 654, 8);

  // Flowing horse tail
  final tail = Path()
    ..moveTo(735, 458)
    ..cubicTo(835, 468, 868, 575, 822, 682)
    ..cubicTo(786, 655, 768, 575, 742, 520)
    ..close();

  // Legs + hooves
  final backLeg1 = ArtPath.rrect(612, 575, 672, 785, 22);
  final backLeg2 = ArtPath.rrect(678, 575, 738, 785, 22);
  final frontLeg1 = ArtPath.rrect(418, 575, 478, 785, 22);
  final frontLeg2 = ArtPath.rrect(486, 575, 546, 785, 22);
  final hoof1 = ArtPath.rrect(416, 752, 480, 792, 10);
  final hoof2 = ArtPath.rrect(484, 752, 548, 792, 10);
  final hoof3 = ArtPath.rrect(610, 752, 674, 792, 10);
  final hoof4 = ArtPath.rrect(676, 752, 740, 792, 10);

  // Horse torso
  final body = ArtPath.oval(575, 518, 195, 114);
  final saddlePatch = ArtPath.oval(585, 485, 88, 54);

  // Neck bending gracefully down to graze on the grass!
  final neck = Path()
    ..moveTo(435, 455)
    ..cubicTo(348, 475, 265, 548, 222, 635)
    ..lineTo(318, 668)
    ..cubicTo(355, 608, 412, 578, 478, 565)
    ..close();

  final mane = Path()
    ..moveTo(435, 438)
    ..cubicTo(345, 445, 255, 508, 212, 598)
    ..quadraticBezierTo(255, 598, 282, 558)
    ..quadraticBezierTo(348, 495, 445, 475)
    ..close();

  final head = ArtPath.rotatedOval(238, 678, 86, 54, -0.78);
  final muzzle = ArtPath.rotatedOval(198, 732, 46, 36, -0.75);
  final ear = ArtPath.leaf(268, 618, 305, 548, 20);

  // Lush grass tufts right by horse's mouth!
  final grassTuft1 = Path()
    ..moveTo(118, 795)
    ..quadraticBezierTo(132, 725, 165, 765)
    ..quadraticBezierTo(182, 712, 212, 768)
    ..quadraticBezierTo(232, 728, 256, 795)
    ..close();
  final flower1 = ArtPath.circle(338, 845, 24);
  final flower2 = ArtPath.circle(785, 855, 24);

  final eye = ArtPath.circle(252, 658, 11);

  return ColoringObject(
    id: 'horse_grazing',
    title: 'Grazing Horse',
    category: 'Animals',
    cardColor: const Color(0xFFEFF8E8),
    regions: [
      ColoringRegion(id: 'bg', label: 'Sky', path: bg, drawOutline: false),
      ColoringRegion(id: 'sun', label: 'Sun', path: ArtPath.circle(135, 132, 60)),
      ColoringRegion(id: 'cloud', label: 'Cloud', path: ArtPath.cloud(735, 145, 0.82)),
      ColoringRegion(id: 'fence_rail', label: 'Fence Rail', path: fenceRail),
      ColoringRegion(id: 'fence_p1', label: 'Fence Post 1', path: fencePost1),
      ColoringRegion(id: 'fence_p2', label: 'Fence Post 2', path: fencePost2),
      ColoringRegion(id: 'pasture', label: 'Green Pasture', path: pasture),
      ColoringRegion(id: 'tail', label: 'Flowing Tail', path: tail),
      ColoringRegion(id: 'back_leg1', label: 'Back Leg 1', path: backLeg1),
      ColoringRegion(id: 'back_leg2', label: 'Back Leg 2', path: backLeg2),
      ColoringRegion(id: 'front_leg1', label: 'Front Leg 1', path: frontLeg1),
      ColoringRegion(id: 'front_leg2', label: 'Front Leg 2', path: frontLeg2),
      ColoringRegion(id: 'hoof1', label: 'Hoof 1', path: hoof1),
      ColoringRegion(id: 'hoof2', label: 'Hoof 2', path: hoof2),
      ColoringRegion(id: 'hoof3', label: 'Hoof 3', path: hoof3),
      ColoringRegion(id: 'hoof4', label: 'Hoof 4', path: hoof4),
      ColoringRegion(id: 'body', label: 'Horse Body', path: body),
      ColoringRegion(id: 'patch', label: 'Back Spot', path: saddlePatch),
      ColoringRegion(id: 'neck', label: 'Neck', path: neck),
      ColoringRegion(id: 'mane', label: 'Mane', path: mane),
      ColoringRegion(id: 'ear', label: 'Ear', path: ear),
      ColoringRegion(id: 'head', label: 'Head', path: head),
      ColoringRegion(id: 'muzzle', label: 'Nose', path: muzzle),
      ColoringRegion(id: 'grass_tuft', label: 'Fresh Grass', path: grassTuft1),
      ColoringRegion(id: 'daisy1', label: 'Meadow Flower 1', path: flower1),
      ColoringRegion(id: 'daisy2', label: 'Meadow Flower 2', path: flower2),
    ],
    detailLines: [
      ColoringDetailLine(path: eye, fill: true),
      ColoringDetailLine(path: ArtPath.circle(248, 654, 4), fill: true, color: Colors.white),
      ColoringDetailLine(path: ArtPath.circle(188, 742, 5.5), fill: true),
    ],
    previewPalette: const {
      'bg': Color(0xFFCAE9FF),
      'sun': Color(0xFFFFD60A),
      'cloud': Color(0xFFFFFFFF),
      'fence_rail': Color(0xFFD9AE94),
      'fence_p1': Color(0xFFC68B59),
      'fence_p2': Color(0xFFC68B59),
      'pasture': Color(0xFF7ED957),
      'body': Color(0xFFC68B59),
      'neck': Color(0xFFC68B59),
      'head': Color(0xFFC68B59),
      'ear': Color(0xFFC68B59),
      'patch': Color(0xFFFFF3E2),
      'muzzle': Color(0xFFFAD4B4),
      'mane': Color(0xFF6F4518),
      'tail': Color(0xFF6F4518),
      'back_leg1': Color(0xFFB57B4A),
      'back_leg2': Color(0xFFC68B59),
      'front_leg1': Color(0xFFB57B4A),
      'front_leg2': Color(0xFFC68B59),
      'hoof1': Color(0xFF4A2C2A),
      'hoof2': Color(0xFF4A2C2A),
      'hoof3': Color(0xFF4A2C2A),
      'hoof4': Color(0xFF4A2C2A),
      'grass_tuft': Color(0xFF2ECC40),
      'daisy1': Color(0xFFFFD60A),
      'daisy2': Color(0xFFFF8FAB),
    },
  );
}

// 4. Joyful Dolphin Jumping Above Water
ColoringObject _dolphinJumpingWater() {
  final bg = ArtPath.rect(0, 0, 1000, 1000);
  final backSea = ArtPath.wave(690, 48, crests: 3);
  final frontSea = ArtPath.wave(790, 52, crests: 3);

  // Rainbow arc behind jumping dolphin!
  final rainbowOuter = Path()
    ..moveTo(120, 690)
    ..arcToPoint(const Offset(880, 690), radius: const Radius.circular(380))
    ..lineTo(820, 690)
    ..arcToPoint(const Offset(180, 690), radius: const Radius.circular(320), clockwise: false)
    ..close();
  final rainbowInner = Path()
    ..moveTo(180, 690)
    ..arcToPoint(const Offset(820, 690), radius: const Radius.circular(320))
    ..lineTo(765, 690)
    ..arcToPoint(const Offset(235, 690), radius: const Radius.circular(265), clockwise: false)
    ..close();

  // Graceful arcing dolphin body leaping right!
  final dolphinBody = Path()
    ..moveTo(222, 650) // tail base
    ..cubicTo(240, 395, 485, 255, 705, 368) // high arched back
    ..cubicTo(778, 408, 825, 452, 855, 468) // cute snout tip
    ..cubicTo(820, 502, 765, 508, 718, 492) // jaw
    ..cubicTo(568, 458, 398, 522, 272, 668) // sleek belly curve
    ..close();

  final dolphinBelly = Path()
    ..moveTo(718, 492)
    ..cubicTo(575, 458, 412, 512, 298, 638)
    ..cubicTo(395, 472, 565, 418, 725, 458)
    ..close();

  final dorsalFin = Path()
    ..moveTo(455, 326)
    ..quadraticBezierTo(405, 212, 535, 295)
    ..quadraticBezierTo(518, 318, 455, 326)
    ..close();

  final flipper = Path()
    ..moveTo(572, 465)
    ..cubicTo(548, 545, 608, 592, 655, 548)
    ..cubicTo(645, 505, 618, 472, 572, 465)
    ..close();

  final tailFlukeL = Path()
    ..moveTo(232, 645)
    ..cubicTo(148, 622, 118, 685, 165, 732)
    ..quadraticBezierTo(212, 718, 252, 668)
    ..close();

  final tailFlukeR = Path()
    ..moveTo(252, 662)
    ..cubicTo(305, 718, 368, 705, 362, 648)
    ..quadraticBezierTo(308, 635, 252, 662)
    ..close();

  // Sparkling splash droplets!
  final drop1 = ArtPath.teardrop(772, 542, 792, 612, 20);
  final drop2 = ArtPath.teardrop(845, 568, 875, 632, 18);
  final drop3 = ArtPath.teardrop(168, 520, 145, 588, 18);
  final drop4 = ArtPath.teardrop(365, 575, 392, 642, 17);

  final eye = ArtPath.circle(718, 416, 13);
  final smile = Path()
    ..moveTo(745, 464)
    ..quadraticBezierTo(785, 478, 825, 462);

  return ColoringObject(
    id: 'dolphin_jumping',
    title: 'Jumping Dolphin',
    category: 'Animals',
    cardColor: const Color(0xFFE3F6FF),
    regions: [
      ColoringRegion(id: 'bg', label: 'Sky', path: bg, drawOutline: false),
      ColoringRegion(id: 'sun', label: 'Sun', path: ArtPath.circle(155, 145, 64)),
      ColoringRegion(id: 'cloud', label: 'Cloud', path: ArtPath.cloud(815, 145, 0.78)),
      ColoringRegion(id: 'rainbow1', label: 'Rainbow Outer', path: rainbowOuter),
      ColoringRegion(id: 'rainbow2', label: 'Rainbow Inner', path: rainbowInner),
      ColoringRegion(id: 'dorsal', label: 'Top Fin', path: dorsalFin),
      ColoringRegion(id: 'tail_l', label: 'Left Tail Fin', path: tailFlukeL),
      ColoringRegion(id: 'tail_r', label: 'Right Tail Fin', path: tailFlukeR),
      ColoringRegion(id: 'dolphin', label: 'Dolphin', path: dolphinBody),
      ColoringRegion(id: 'belly', label: 'Dolphin Belly', path: dolphinBelly),
      ColoringRegion(id: 'flipper', label: 'Side Fin', path: flipper),
      ColoringRegion(id: 'drop1', label: 'Splash 1', path: drop1),
      ColoringRegion(id: 'drop2', label: 'Splash 2', path: drop2),
      ColoringRegion(id: 'drop3', label: 'Splash 3', path: drop3),
      ColoringRegion(id: 'drop4', label: 'Splash 4', path: drop4),
      ColoringRegion(id: 'back_sea', label: 'Ocean Wave', path: backSea),
      ColoringRegion(id: 'front_sea', label: 'Front Wave', path: frontSea),
    ],
    detailLines: [
      ColoringDetailLine(path: ArtPath.sunRays(155, 145, 76, 102), strokeWidth: 7.0),
      ColoringDetailLine(path: eye, fill: true),
      ColoringDetailLine(path: ArtPath.circle(714, 412, 4.5), fill: true, color: Colors.white),
      ColoringDetailLine(path: smile, strokeWidth: 6.5),
    ],
    previewPalette: const {
      'bg': Color(0xFFD6F5FF),
      'sun': Color(0xFFFFD60A),
      'cloud': Color(0xFFFFFFFF),
      'rainbow1': Color(0xFFFF8FAB),
      'rainbow2': Color(0xFFFFE66D),
      'dolphin': Color(0xFF4CC9F0),
      'belly': Color(0xFFE8FAFF),
      'dorsal': Color(0xFF2E86FF),
      'flipper': Color(0xFF2E86FF),
      'tail_l': Color(0xFF2E86FF),
      'tail_r': Color(0xFF2E86FF),
      'drop1': Color(0xFF9BF6FF),
      'drop2': Color(0xFF9BF6FF),
      'drop3': Color(0xFF9BF6FF),
      'drop4': Color(0xFF9BF6FF),
      'back_sea': Color(0xFF2E86FF),
      'front_sea': Color(0xFF00A8E8),
    },
  );
}

// 5. Kids Playing on Swing & Flying a Kite
ColoringObject _kidsSwingFlyingKite() {
  final bg = ArtPath.rect(0, 0, 1000, 1000);
  final park = ArtPath.hill(780, 500, 740, 780);

  // Sturdy park tree on left holding the wooden swing!
  final trunk = Path()
    ..moveTo(118, 790)
    ..quadraticBezierTo(135, 520, 128, 305)
    ..lineTo(222, 305)
    ..quadraticBezierTo(215, 360, 495, 338) // long branch for swing
    ..lineTo(495, 385)
    ..quadraticBezierTo(235, 412, 226, 790)
    ..close();

  final canopy = ArtPath.cloud(235, 225, 1.95);

  // Kid 1 on the swing!
  final swingSeat = ArtPath.rrect(285, 658, 435, 688, 12);
  final kid1Shirt = ArtPath.rrect(325, 548, 398, 658, 26);
  final kid1Head = ArtPath.circle(362, 492, 52);
  final kid1Hair = Path()
    ..moveTo(310, 488)
    ..arcToPoint(const Offset(414, 488), radius: const Radius.circular(52))
    ..quadraticBezierTo(362, 462, 310, 488)
    ..close();
  final kid1Shoes = ArtPath.oval(432, 685, 42, 24);

  // Kid 2 standing on grass flying a bright kite!
  final kid2Shirt = Path()
    ..moveTo(640, 622)
    ..lineTo(724, 622)
    ..lineTo(742, 742)
    ..lineTo(622, 742)
    ..close();
  final kid2Head = ArtPath.circle(682, 566, 48);
  final kid2Cap = Path()
    ..moveTo(632, 558)
    ..arcToPoint(const Offset(732, 558), radius: const Radius.circular(50))
    ..lineTo(758, 565)
    ..lineTo(632, 565)
    ..close();

  // Bright diamond kite with 4 color panels & bows in breezy sky!
  final kiteTopL = ArtPath.polygon([const Offset(785, 118), const Offset(785, 225), const Offset(700, 225)]);
  final kiteTopR = ArtPath.polygon([const Offset(785, 118), const Offset(870, 225), const Offset(785, 225)]);
  final kiteBotL = ArtPath.polygon([const Offset(700, 225), const Offset(785, 225), const Offset(785, 355)]);
  final kiteBotR = ArtPath.polygon([const Offset(785, 225), const Offset(870, 225), const Offset(785, 355)]);
  final bow1 = ArtPath.star(818, 422, 24, 10, points: 4);
  final bow2 = ArtPath.star(862, 482, 22, 9, points: 4);

  final ropesAndString = Path()
    // Swing ropes
    ..moveTo(306, 368)
    ..lineTo(306, 658)
    ..moveTo(414, 362)
    ..lineTo(414, 658)
    // Kite string from kid2 hand to kite
    ..moveTo(718, 636)
    ..quadraticBezierTo(775, 490, 785, 355)
    // Kite tail
    ..moveTo(785, 355)
    ..quadraticBezierTo(825, 428, 882, 512)
    // Kid 2 legs
    ..moveTo(662, 742)
    ..lineTo(654, 822)
    ..moveTo(702, 742)
    ..lineTo(710, 822);

  final faces = Path()
    ..addOval(Rect.fromCircle(center: const Offset(348, 488), radius: 6))
    ..addOval(Rect.fromCircle(center: const Offset(378, 488), radius: 6))
    ..addOval(Rect.fromCircle(center: const Offset(668, 566), radius: 6))
    ..addOval(Rect.fromCircle(center: const Offset(696, 566), radius: 6));

  return ColoringObject(
    id: 'swing_kite',
    title: 'Swing & Kite',
    category: 'Kids & Play',
    cardColor: const Color(0xFFFFF4DC),
    regions: [
      ColoringRegion(id: 'bg', label: 'Sky', path: bg, drawOutline: false),
      ColoringRegion(id: 'sun', label: 'Sun', path: ArtPath.circle(555, 118, 54)),
      ColoringRegion(id: 'park', label: 'Park Grass', path: park),
      ColoringRegion(id: 'trunk', label: 'Tree Trunk', path: trunk),
      ColoringRegion(id: 'canopy', label: 'Tree Leaves', path: canopy),
      ColoringRegion(id: 'swing_seat', label: 'Swing Seat', path: swingSeat),
      ColoringRegion(id: 'kid1_shoes', label: 'Swing Shoes', path: kid1Shoes),
      ColoringRegion(id: 'kid1_shirt', label: 'Swing Shirt', path: kid1Shirt),
      ColoringRegion(id: 'kid1_head', label: 'Swing Kid Face', path: kid1Head),
      ColoringRegion(id: 'kid1_hair', label: 'Swing Kid Hair', path: kid1Hair),
      ColoringRegion(id: 'kid2_shirt', label: 'Kite Kid Outfit', path: kid2Shirt),
      ColoringRegion(id: 'kid2_head', label: 'Kite Kid Face', path: kid2Head),
      ColoringRegion(id: 'kid2_cap', label: 'Cap', path: kid2Cap),
      ColoringRegion(id: 'kite_tl', label: 'Kite Top Left', path: kiteTopL),
      ColoringRegion(id: 'kite_tr', label: 'Kite Top Right', path: kiteTopR),
      ColoringRegion(id: 'kite_bl', label: 'Kite Bottom Left', path: kiteBotL),
      ColoringRegion(id: 'kite_br', label: 'Kite Bottom Right', path: kiteBotR),
      ColoringRegion(id: 'bow1', label: 'Kite Bow 1', path: bow1),
      ColoringRegion(id: 'bow2', label: 'Kite Bow 2', path: bow2),
    ],
    detailLines: [
      ColoringDetailLine(path: ropesAndString, strokeWidth: 7.0),
      ColoringDetailLine(path: faces, fill: true),
      ColoringDetailLine(path: ArtPath.smile(363, 506, 14, 10), strokeWidth: 5.5),
      ColoringDetailLine(path: ArtPath.smile(682, 582, 14, 10), strokeWidth: 5.5),
    ],
    previewPalette: const {
      'bg': Color(0xFFCAE9FF),
      'sun': Color(0xFFFFD60A),
      'park': Color(0xFF7ED957),
      'trunk': Color(0xFF9C6644),
      'canopy': Color(0xFF2ECC40),
      'swing_seat': Color(0xFFFF8C00),
      'kid1_shirt': Color(0xFFFF5E99),
      'kid1_head': Color(0xFFFAD4B4),
      'kid1_hair': Color(0xFF6F4518),
      'kid1_shoes': Color(0xFF2E86FF),
      'kid2_shirt': Color(0xFF2E86FF),
      'kid2_head': Color(0xFFE6B17E),
      'kid2_cap': Color(0xFFFF3B30),
      'kite_tl': Color(0xFFFF3B30),
      'kite_tr': Color(0xFFFFD60A),
      'kite_bl': Color(0xFF00C2CB),
      'kite_br': Color(0xFFAF52DE),
      'bow1': Color(0xFFFF5E99),
      'bow2': Color(0xFFFFD60A),
    },
  );
}

// 6. Apple Falling From Tree
ColoringObject _appleFallingFromTree() {
  final bg = ArtPath.rect(0, 0, 1000, 1000);
  final ground = ArtPath.hill(785, 500, 742, 785);

  final trunk = Path()
    ..moveTo(415, 815)
    ..quadraticBezierTo(445, 620, 442, 445)
    ..lineTo(558, 445)
    ..quadraticBezierTo(555, 620, 585, 815)
    ..close();

  // Lush layered tree canopy
  final canopyBack = ArtPath.circle(500, 310, 232);
  final canopyLeft = ArtPath.circle(328, 365, 138);
  final canopyRight = ArtPath.circle(672, 365, 138);
  final canopyTop = ArtPath.circle(500, 212, 146);

  // Cute apple path helper
  Path appleAt(double cx, double cy, double r) {
    return Path()
      ..moveTo(cx, cy - r * 0.65)
      ..cubicTo(cx - r * 0.85, cy - r * 1.15, cx - r * 1.18, cy + r * 0.2, cx - r * 0.45, cy + r * 0.88)
      ..quadraticBezierTo(cx, cy + r * 0.72, cx + r * 0.45, cy + r * 0.88)
      ..cubicTo(cx + r * 1.18, cy + r * 0.2, cx + r * 0.85, cy - r * 1.15, cx, cy - r * 0.65)
      ..close();
  }

  // Apples in the tree
  final apple1 = appleAt(345, 345, 42);
  final apple2 = appleAt(485, 225, 42);
  final apple3 = appleAt(625, 315, 42);
  final apple4 = appleAt(445, 395, 40);

  // Hero Falling Apple mid-air with cute leaf and whoosh motion lines!
  final fallingApple = appleAt(708, 612, 54);
  final fallingLeaf = ArtPath.leaf(712, 558, 772, 520, 18);

  // Basket waiting softly below on the grass!
  final basket = Path()
    ..moveTo(626, 752)
    ..lineTo(790, 752)
    ..lineTo(762, 858)
    ..lineTo(654, 858)
    ..close();
  final basketRim = ArtPath.rrect(612, 728, 804, 760, 14);
  final basketApple = appleAt(695, 725, 36);

  final motionLines = Path()
    ..moveTo(676, 470)
    ..lineTo(684, 522)
    ..moveTo(712, 456)
    ..lineTo(712, 514)
    ..moveTo(746, 474)
    ..lineTo(738, 526);
  final treeHollow = ArtPath.oval(500, 628, 30, 44);

  return ColoringObject(
    id: 'apple_falling_tree',
    title: 'Falling Apple Tree',
    category: 'Nature',
    cardColor: const Color(0xFFFFEFEA),
    regions: [
      ColoringRegion(id: 'bg', label: 'Sky', path: bg, drawOutline: false),
      ColoringRegion(id: 'sun', label: 'Sun', path: ArtPath.circle(140, 136, 60)),
      ColoringRegion(id: 'cloud', label: 'Cloud', path: ArtPath.cloud(832, 136, 0.78)),
      ColoringRegion(id: 'ground', label: 'Grass', path: ground),
      ColoringRegion(id: 'trunk', label: 'Tree Trunk', path: trunk),
      ColoringRegion(id: 'hollow', label: 'Tree Hollow', path: treeHollow),
      ColoringRegion(id: 'canopy_b', label: 'Tree Crown', path: canopyBack),
      ColoringRegion(id: 'canopy_l', label: 'Left Leaves', path: canopyLeft),
      ColoringRegion(id: 'canopy_r', label: 'Right Leaves', path: canopyRight),
      ColoringRegion(id: 'canopy_t', label: 'Top Leaves', path: canopyTop),
      ColoringRegion(id: 'apple1', label: 'Tree Apple 1', path: apple1),
      ColoringRegion(id: 'apple2', label: 'Tree Apple 2', path: apple2),
      ColoringRegion(id: 'apple3', label: 'Tree Apple 3', path: apple3),
      ColoringRegion(id: 'apple4', label: 'Tree Apple 4', path: apple4),
      ColoringRegion(id: 'falling_apple', label: 'Falling Apple', path: fallingApple),
      ColoringRegion(id: 'falling_leaf', label: 'Apple Leaf', path: fallingLeaf),
      ColoringRegion(id: 'basket_apple', label: 'Basket Apple', path: basketApple),
      ColoringRegion(id: 'basket', label: 'Picnic Basket', path: basket),
      ColoringRegion(id: 'basket_rim', label: 'Basket Rim', path: basketRim),
    ],
    detailLines: [
      ColoringDetailLine(path: motionLines, strokeWidth: 7.0),
      ColoringDetailLine(
        path: Path()
          ..moveTo(708, 568)
          ..quadraticBezierTo(706, 540, 720, 526),
        strokeWidth: 7.5,
      ),
    ],
    previewPalette: const {
      'bg': Color(0xFFD6F3FF),
      'sun': Color(0xFFFFD60A),
      'cloud': Color(0xFFFFFFFF),
      'ground': Color(0xFF7ED957),
      'trunk': Color(0xFF8D5524),
      'hollow': Color(0xFF5C3A21),
      'canopy_b': Color(0xFF2ECC40),
      'canopy_l': Color(0xFF52B788),
      'canopy_r': Color(0xFF52B788),
      'canopy_t': Color(0xFF7ED957),
      'apple1': Color(0xFFFF3B30),
      'apple2': Color(0xFFFF3B30),
      'apple3': Color(0xFFFF3B30),
      'apple4': Color(0xFFFF595E),
      'falling_apple': Color(0xFFFF3B30),
      'falling_leaf': Color(0xFF2ECC40),
      'basket_apple': Color(0xFFFF595E),
      'basket': Color(0xFFE6B17E),
      'basket_rim': Color(0xFFC68B59),
    },
  );
}
