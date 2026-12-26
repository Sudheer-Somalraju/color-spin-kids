import 'dart:math' as math;

import 'package:color_spin_kids/data/repositories/artwork_repository.dart';
import 'package:color_spin_kids/data/services/sound_effects_service.dart';
import 'package:color_spin_kids/domain/models/painting_tool.dart';
import 'package:color_spin_kids/domain/models/user_sketch.dart';
import 'package:color_spin_kids/domain/utils/paint_color_mixer.dart';
import 'package:color_spin_kids/domain/utils/sketch_flood_fill_engine.dart';
import 'package:color_spin_kids/main.dart';
import 'package:color_spin_kids/ui/features/studio/view_models/studio_view_model.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

class _SpySoundEffectsService extends SoundEffectsService {
  int fushPlayCount = 0;

  @override
  Future<void> playFushSound() async {
    if (isMuted) return;
    fushPlayCount++;
  }
}

void main() {
  group('ArtworkRepository catalog', () {
    test('provides at least 50 unique coloring objects including all 6 requested scenes', () {
      final repo = ArtworkRepository();
      final objects = repo.coloringObjects;

      expect(objects.length, greaterThanOrEqualTo(50));

      final ids = objects.map((o) => o.id).toSet();
      expect(ids.length, equals(objects.length));

      final titles = objects.map((o) => o.title).toSet();
      expect(titles, contains('Elephant & Sugarcane'));
      expect(titles, contains('Bunny & Carrot'));
      expect(titles, contains('Grazing Horse'));
      expect(titles, contains('Jumping Dolphin'));
      expect(titles, contains('Swing & Kite'));
      expect(titles, contains('Falling Apple Tree'));

      for (final obj in objects) {
        expect(obj.regions.length, greaterThanOrEqualTo(6), reason: obj.title);
      }
    });
  });

  group('PaintColorMixer RYB mixing', () {
    test('mixing Yellow and Blue produces a green hue', () {
      final green = PaintColorMixer.mixPaint(
        const Color(0xFFFFE119),
        const Color(0xFF2962FF),
      );
      final hsl = HSLColor.fromColor(green);
      expect(hsl.hue, inInclusiveRange(80, 170));
      expect(hsl.saturation, greaterThan(0.3));
    });

    test('mixing Red and Yellow produces an orange hue', () {
      final orange = PaintColorMixer.mixPaint(
        const Color(0xFFFF3B30),
        const Color(0xFFFFE119),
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

  group('SketchFloodFillEngine', () {
    test('extracts outlines and flood-fills inside closed circle without leaking outside', () {
      const size = 128;
      final rgba = SketchFloodFillEngine.createTestCircleSketch(size);
      final engine = SketchFloodFillEngine(
        width: size,
        height: size,
        sourceRgba: rgba,
      );

      expect(engine.linePixelCount, greaterThan(200));

      // Fill inside the circle center (64, 64) with red
      final before = engine.captureFillSnapshot();
      final filled = engine.floodFill(64, 64, const Color(0xFFFF3B30));
      expect(filled, isTrue);

      final bytes = engine.fillRgbaBytes;
      // Center pixel should now be red
      const centerOff = (64 * size + 64) * 4;
      expect(bytes[centerOff], equals(255));
      expect(bytes[centerOff + 1], equals(59));
      expect(bytes[centerOff + 2], equals(48));

      // Outer corner pixel (4, 4) should remain white (no leak!)
      const cornerOff = (4 * size + 4) * 4;
      expect(bytes[cornerOff], equals(255));
      expect(bytes[cornerOff + 1], equals(255));
      expect(bytes[cornerOff + 2], equals(255));

      // Restoring undo snapshot reverts center back to white
      engine.restoreFillSnapshot(before);
      expect(engine.fillRgbaBytes[centerOff + 1], equals(255));
    });
  });

  group('StudioViewModel', () {
    test('fills regions, draws clipped strokes, and supports lossless undo/redo', () async {
      final repo = ArtworkRepository();
      final vm = StudioViewModel(artworkRepository: repo);

      expect(vm.coloringObjects.length, greaterThanOrEqualTo(50));
      expect(vm.palettes.length, equals(7));
      expect(vm.palettes.any((p) => p.id == 'glitter' && p.isGlitter), isTrue);

      // Fill sky background
      vm.selectColor(const Color(0xFF2E86FF));
      vm.handleCanvasTap(const Offset(50, 50));
      expect(vm.regionColors['bg'], equals(const Color(0xFF2E86FF)));
      expect(vm.canUndo, isTrue);

      // Fill with a Glitter color and verify glitter state + undo/redo
      vm.selectColor(const Color(0xFFFFC300), isGlitter: true);
      expect(vm.isSelectedGlitter, isTrue);
      vm.handleCanvasTap(const Offset(50, 50));
      expect(vm.glitterRegions, contains('bg'));
      expect(vm.hasAnyGlitter, isTrue);

      await vm.undo();
      expect(vm.glitterRegions, isNot(contains('bg')));
      await vm.redo();
      expect(vm.glitterRegions, contains('bg'));

      // Draw a freehand glitter brush stroke
      vm.selectTool(PaintingTool.brush);
      vm.startStroke(const Offset(500, 600));
      vm.appendStrokePoint(const Offset(520, 610));
      vm.endStroke();
      expect(vm.strokes.length, equals(1));
      expect(vm.strokes.first.clipRegionId, isNotNull);
      expect(vm.strokes.first.isGlitter, isTrue);

      // Undo stroke and redo stroke
      await vm.undo();
      expect(vm.strokes, isEmpty);
      expect(vm.canRedo, isTrue);

      await vm.redo();
      expect(vm.strokes.length, equals(1));

      // Applying mixed color with glitter saves into My Mixes palette
      const customColor = Color(0xFF12AB89);
      vm.applyMixedColor(customColor, isGlitter: true);
      expect(vm.selectedColor, equals(customColor));
      expect(vm.isSelectedGlitter, isTrue);
      expect(vm.currentPalette.id, equals('mixes'));
      expect(vm.currentPalette.colors.first, equals(customColor));
    });
  });

  group('ColorSpinKidsApp widget tests', () {
    testWidgets('shows Upload Sketch, filters 60+ styles, opens Elephant & Sugarcane, zooms, and uses Glitter & Spinner Mixer',
        (WidgetTester tester) async {
      await tester.pumpWidget(const ColorSpinKidsApp());
      await tester.pumpAndSettle();

      // Home screen shows Upload Sketch CTA and requested featured scenes
      expect(find.text('ColorSpin Kids'), findsOneWidget);
      expect(find.byKey(const Key('upload_sketch_card')), findsOneWidget);
      expect(find.text('Elephant & Sugarcane'), findsOneWidget);
      expect(find.text('Bunny & Carrot'), findsOneWidget);

      // Filter by Animals category
      await tester.tap(find.textContaining('Animals ('));
      await tester.pumpAndSettle();
      expect(find.text('Elephant & Sugarcane'), findsOneWidget);

      // Open Elephant & Sugarcane studio
      await tester.tap(find.text('Elephant & Sugarcane'));
      await tester.pumpAndSettle();

      expect(find.text('Fill'), findsOneWidget);
      expect(find.text('Brush'), findsOneWidget);
      expect(find.text('100%'), findsOneWidget);

      // Verify desktop wide screen uses vertical paint dock with Glitter & all palettes visible
      expect(find.byKey(const Key('vertical_palette_dock')), findsOneWidget);
      expect(find.text('Rainbow'), findsOneWidget);
      expect(find.text('Glitter'), findsOneWidget);
      expect(find.text('My Mixes'), findsOneWidget);
      expect(find.text('Move'), findsOneWidget);

      // Switch to Glitter palette
      await tester.tap(find.text('Glitter'));
      await tester.pumpAndSettle();

      // Tap Zoom In (+) button and verify zoom increases to 140%
      await tester.tap(find.byTooltip('Zoom In'));
      await tester.pump();
      expect(find.text('140%'), findsOneWidget);

      // Open Spinner Color Mixer sheet, enable Glitter, and use Mix 2 Colors
      await tester.tap(find.byKey(const Key('spinner_mixer_launcher')));
      await tester.pumpAndSettle();
      expect(find.text('Color Spinner Mixer'), findsOneWidget);

      await tester.tap(find.byKey(const Key('mixer_glitter_toggle')));
      await tester.pump();
      expect(find.text('Glitter ON'), findsOneWidget);

      await tester.tap(find.text('Mix 2 Colors'));
      await tester.pumpAndSettle();
      expect(find.text('Color 1'), findsOneWidget);

      await tester.tap(find.byKey(const Key('use_mixed_color_button')));
      await tester.pumpAndSettle();
      expect(find.text('Color Spinner Mixer'), findsNothing);
    });

    testWidgets('uses horizontal palette dock on mobile portrait screens',
        (WidgetTester tester) async {
      tester.view.physicalSize = const Size(400, 840);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      await tester.pumpWidget(const ColorSpinKidsApp());
      await tester.pumpAndSettle();

      await tester.tap(find.text('Elephant & Sugarcane'));
      await tester.pumpAndSettle();

      expect(find.byKey(const Key('horizontal_palette_dock')), findsOneWidget);
      expect(find.byKey(const Key('vertical_palette_dock')), findsNothing);
    });

    testWidgets('supports painting an uploaded sketch via StudioViewModel',
        (WidgetTester tester) async {
      final repo = ArtworkRepository();
      final vm = StudioViewModel(artworkRepository: repo);
      const sketch = UserSketch(
        id: 'test_sketch_1',
        path: '/tmp/nonexistent.png',
        title: 'My Drawing',
        timestampMs: 12345,
      );

      await tester.runAsync(() async {
        await vm.openSketchFromRgba(
          sketch: sketch,
          width: 64,
          height: 64,
          rgbaBytes: SketchFloodFillEngine.createTestCircleSketch(64),
        );
      });

      expect(vm.isSketchMode, isTrue);
      expect(vm.activeTitle, equals('My Drawing'));
      expect(vm.sketchFillImage, isNotNull);
      expect(vm.sketchLineImage, isNotNull);
    });

    test('plays fush sound on choosing a color and filling, and respects mute toggle', () {
      final repo = ArtworkRepository();
      final spySound = _SpySoundEffectsService();
      final vm = StudioViewModel(
        artworkRepository: repo,
        soundEffects: spySound,
      );

      expect(spySound.fushPlayCount, equals(0));

      // Choosing a color plays fush sound
      vm.selectColor(const Color(0xFF2E86FF));
      expect(spySound.fushPlayCount, equals(1));

      // Filling a region plays the same fush sound
      vm.handleCanvasTap(const Offset(50, 50));
      expect(spySound.fushPlayCount, equals(2));

      // Choosing a mixed color from the Spinner Mixer plays fush sound
      vm.applyMixedColor(const Color(0xFF42D6A4));
      expect(spySound.fushPlayCount, equals(3));

      // Muting silences sound until unmuted
      vm.toggleSoundMuted();
      expect(vm.isSoundMuted, isTrue);
      vm.selectColor(const Color(0xFFFFD60A));
      vm.handleCanvasTap(const Offset(50, 50));
      expect(spySound.fushPlayCount, equals(3));

      // Unmuting restores fush sound
      vm.toggleSoundMuted();
      expect(vm.isSoundMuted, isFalse);
      vm.handleCanvasTap(const Offset(50, 50));
      expect(spySound.fushPlayCount, equals(4));
    });
  });
}
