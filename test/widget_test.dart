import 'dart:math' as math;

import 'package:color_spin_kids/data/repositories/artwork_repository.dart';
import 'package:color_spin_kids/domain/models/painting_tool.dart';
import 'package:color_spin_kids/domain/utils/paint_color_mixer.dart';
import 'package:color_spin_kids/main.dart';
import 'package:color_spin_kids/ui/features/studio/view_models/studio_view_model.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  group('PaintColorMixer RYB mixing', () {
    test('mixing Yellow and Blue produces a green hue', () {
      final green = PaintColorMixer.mixPaint(
        const Color(0xFFFFE119), // Yellow
        const Color(0xFF2962FF), // Blue
      );
      final hsl = HSLColor.fromColor(green);
      expect(hsl.hue, inInclusiveRange(80, 170));
      expect(hsl.saturation, greaterThan(0.3));
    });

    test('mixing Red and Yellow produces an orange hue', () {
      final orange = PaintColorMixer.mixPaint(
        const Color(0xFFFF3B30), // Red
        const Color(0xFFFFE119), // Yellow
      );
      final hsl = HSLColor.fromColor(orange);
      expect(hsl.hue, inInclusiveRange(15, 50));
    });

    test('spinner angle rotates cleanly through wheel colors', () {
      final atZero = PaintColorMixer.colorFromSpinner(
        wheelAngleRadians: 0,
        shade: 0,
      );
      final atHalfTurn = PaintColorMixer.colorFromSpinner(
        wheelAngleRadians: -math.pi,
        shade: 0,
      );
      expect(atZero.toARGB32(), isNot(equals(atHalfTurn.toARGB32())));
    });
  });

  group('StudioViewModel', () {
    test('fills regions, draws clipped strokes, and supports lossless undo/redo', () {
      final repo = ArtworkRepository();
      final vm = StudioViewModel(artworkRepository: repo);

      expect(vm.coloringObjects.length, equals(8));
      expect(vm.palettes.length, equals(6));

      // Fill sky background
      vm.selectColor(const Color(0xFF2E86FF));
      vm.handleCanvasTap(const Offset(50, 50));
      expect(vm.regionColors['bg'], equals(const Color(0xFF2E86FF)));
      expect(vm.canUndo, isTrue);

      // Draw a freehand brush stroke
      vm.selectTool(PaintingTool.brush);
      vm.startStroke(const Offset(500, 600));
      vm.appendStrokePoint(const Offset(520, 610));
      vm.endStroke();
      expect(vm.strokes.length, equals(1));
      expect(vm.strokes.first.clipRegionId, isNotNull);

      // Undo stroke and redo stroke
      vm.undo();
      expect(vm.strokes, isEmpty);
      expect(vm.canRedo, isTrue);

      vm.redo();
      expect(vm.strokes.length, equals(1));

      // Applying mixed color saves into My Mixes palette
      const customColor = Color(0xFF12AB89);
      vm.applyMixedColor(customColor);
      expect(vm.selectedColor, equals(customColor));
      expect(vm.currentPalette.id, equals('mixes'));
      expect(vm.currentPalette.colors.first, equals(customColor));
    });
  });

  group('ColorSpinKidsApp widget tests', () {
    testWidgets('picks an object, zooms canvas, switches palettes, and uses Spinner Mixer',
        (WidgetTester tester) async {
      await tester.pumpWidget(const ColorSpinKidsApp());

      // Home screen shows app title and objects
      expect(find.text('ColorSpin Kids'), findsOneWidget);
      expect(find.text('Dino Pal'), findsOneWidget);
      expect(find.text('Space Rocket'), findsOneWidget);

      // Open Dino Pal studio
      await tester.tap(find.text('Dino Pal'));
      await tester.pumpAndSettle();

      // Studio tools and default 100% zoom badge appear
      expect(find.text('Fill'), findsOneWidget);
      expect(find.text('Brush'), findsOneWidget);
      expect(find.text('100%'), findsOneWidget);

      // Tap Zoom In (+) button and verify zoom increases to 140%
      await tester.tap(find.byTooltip('Zoom In'));
      await tester.pump();
      expect(find.text('140%'), findsOneWidget);

      // Switch to Pastel palette
      await tester.tap(find.text('Pastel'));
      await tester.pumpAndSettle();

      // Open Spinner Color Mixer sheet
      await tester.tap(find.text('Mix'));
      await tester.pumpAndSettle();
      expect(find.text('Color Spinner Mixer'), findsOneWidget);
      expect(find.byKey(const Key('color_spinner_wheel')), findsOneWidget);

      // Switch to Mix 2 Colors mode and verify mixing bowl shows up
      await tester.tap(find.text('Mix 2 Colors'));
      await tester.pumpAndSettle();
      expect(find.text('Color 1'), findsOneWidget);
      expect(find.text('Color 2'), findsOneWidget);

      // Apply mixed color
      await tester.tap(find.byKey(const Key('use_mixed_color_button')));
      await tester.pumpAndSettle();
      expect(find.text('Color Spinner Mixer'), findsNothing);
    });
  });
}
