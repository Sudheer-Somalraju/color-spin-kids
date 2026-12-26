import 'dart:async';
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:material_ui/material_ui.dart';

import '../../../../data/repositories/artwork_repository.dart';
import '../../../../data/services/sound_effects_service.dart';
import '../../../../data/services/web_bridge.dart';
import '../../../../domain/models/brush_stroke.dart';
import '../../../../domain/models/color_palette.dart';
import '../../../../domain/models/coloring_object.dart';
import '../../../../domain/models/painting_tool.dart';
import '../../../../domain/models/user_sketch.dart';
import '../../../../domain/utils/sketch_flood_fill_engine.dart';

/// Holds the in-memory artwork state for a single vector coloring object.
class _ObjectCanvasState {
  _ObjectCanvasState({
    required this.regionColors,
    required this.glitterRegions,
    required this.strokes,
    required this.undoStack,
    required this.redoStack,
  });

  final Map<String, Color> regionColors;
  final Set<String> glitterRegions;
  final List<BrushStroke> strokes;
  final List<CanvasSnapshot> undoStack;
  final List<CanvasSnapshot> redoStack;
}

class _SketchSnapshot {
  const _SketchSnapshot({
    required this.fillPixels,
    required this.strokes,
  });

  final Uint32List fillPixels;
  final List<BrushStroke> strokes;
}

/// Holds the in-memory flood-fill & brush state for a user-uploaded sketch.
class _SketchCanvasState {
  _SketchCanvasState({
    required this.engine,
    required this.fillImage,
    required this.lineImage,
  });

  final SketchFloodFillEngine engine;
  ui.Image fillImage;
  ui.Image lineImage;
  final List<BrushStroke> strokes = [];
  final List<_SketchSnapshot> undoStack = [];
  final List<_SketchSnapshot> redoStack = [];
  bool hasEdits = false;
}

/// ViewModel managing the kids' painting studio for both vector objects and uploaded sketches.
class StudioViewModel extends ChangeNotifier {
  StudioViewModel({
    required ArtworkRepository artworkRepository,
    SoundEffectsService? soundEffects,
  })  : _artworkRepository = artworkRepository,
        _soundEffects = soundEffects ?? SoundEffectsService(),
        _palettes = List<ColorPalette>.from(artworkRepository.defaultPalettes()),
        _currentObject = artworkRepository.coloringObjects.first {
    _selectedColor = _palettes.first.colors.first;
    _isSelectedGlitter = _palettes.first.isGlitter;
    _ensureObjectState(_currentObject.id);
  }

  static const int _sketchWorkingSize = 512;

  final ArtworkRepository _artworkRepository;
  final SoundEffectsService _soundEffects;
  final Map<String, _ObjectCanvasState> _statesByObjectId = {};
  final Map<String, _SketchCanvasState> _sketchStatesById = {};

  final List<ColorPalette> _palettes;
  int _selectedPaletteIndex = 0;

  ColoringObject _currentObject;
  UserSketch? _activeSketch;
  bool _isLoadingSketch = false;

  Color _selectedColor = const Color(0xFFFF3B30);
  bool _isSelectedGlitter = false;
  PaintingTool _activeTool = PaintingTool.bucket;
  BrushSize _brushSize = BrushSize.medium;
  bool _stayInLines = true;
  double _zoomScale = 1.0;

  BrushStroke? _activeStroke;

  Offset? _lastFillPoint;
  Color? _lastFillColor;
  bool _lastFillIsGlitter = false;
  int _fillRippleTick = 0;

  bool get isSoundMuted => _soundEffects.isMuted;

  void toggleSoundMuted() {
    _soundEffects.toggleMuted();
    notifyListeners();
  }

  List<ColoringObject> get coloringObjects => _artworkRepository.coloringObjects;
  ColoringObject get currentObject => _currentObject;
  UserSketch? get activeSketch => _activeSketch;
  bool get isSketchMode => _activeSketch != null;
  bool get isLoadingSketch => _isLoadingSketch;

  String get activeTitle => _activeSketch?.title ?? _currentObject.title;
  String get activeCanvasKeyId => _activeSketch?.id ?? _currentObject.id;

  List<ColorPalette> get palettes => List.unmodifiable(_palettes);
  int get selectedPaletteIndex => _selectedPaletteIndex;
  ColorPalette get currentPalette => _palettes[_selectedPaletteIndex];

  Color get selectedColor => _selectedColor;
  bool get isSelectedGlitter => _isSelectedGlitter;
  PaintingTool get activeTool => _activeTool;
  BrushSize get brushSize => _brushSize;
  bool get stayInLines => _stayInLines;
  double get zoomScale => _zoomScale;

  BrushStroke? get activeStroke => _activeStroke;
  Offset? get lastFillPoint => _lastFillPoint;
  Color? get lastFillColor => _lastFillColor;
  bool get lastFillIsGlitter => _lastFillIsGlitter;
  int get fillRippleTick => _fillRippleTick;

  _ObjectCanvasState get _currentObjectState => _ensureObjectState(_currentObject.id);

  _SketchCanvasState? get _currentSketchState =>
      _activeSketch == null ? null : _sketchStatesById[_activeSketch!.id];

  ui.Image? get sketchFillImage => _currentSketchState?.fillImage;
  ui.Image? get sketchLineImage => _currentSketchState?.lineImage;
  SketchLineStrength get sketchLineStrength =>
      _currentSketchState?.engine.strength ?? SketchLineStrength.normal;

  Map<String, Color> get regionColors =>
      Map.unmodifiable(_currentObjectState.regionColors);

  Set<String> get glitterRegions =>
      Set.unmodifiable(_currentObjectState.glitterRegions);

  List<BrushStroke> get strokes {
    if (isSketchMode) {
      return List.unmodifiable(_currentSketchState?.strokes ?? const []);
    }
    return List.unmodifiable(_currentObjectState.strokes);
  }

  /// True whenever any painted region or stroke on the current canvas uses glitter.
  bool get hasAnyGlitter {
    if (!isSketchMode && _currentObjectState.glitterRegions.isNotEmpty) {
      return true;
    }
    if (_activeStroke?.isGlitter == true) return true;
    for (final s in strokes) {
      if (s.isGlitter) return true;
    }
    return false;
  }

  bool get canUndo {
    if (isSketchMode) {
      return _currentSketchState?.undoStack.isNotEmpty ?? false;
    }
    return _currentObjectState.undoStack.isNotEmpty;
  }

  bool get canRedo {
    if (isSketchMode) {
      return _currentSketchState?.redoStack.isNotEmpty ?? false;
    }
    return _currentObjectState.redoStack.isNotEmpty;
  }

  bool get hasAnyEdits {
    if (isSketchMode) {
      final s = _currentSketchState;
      return s != null && (s.hasEdits || s.strokes.isNotEmpty);
    }
    return _currentObjectState.regionColors.isNotEmpty ||
        _currentObjectState.strokes.isNotEmpty;
  }

  Map<String, Color> savedColorsFor(String objectId) {
    final s = _statesByObjectId[objectId];
    if (s == null) return const {};
    return Map.unmodifiable(s.regionColors);
  }

  Set<String> savedGlitterRegionsFor(String objectId) {
    final s = _statesByObjectId[objectId];
    if (s == null) return const {};
    return Set.unmodifiable(s.glitterRegions);
  }

  List<BrushStroke> savedStrokesFor(String objectId) {
    final s = _statesByObjectId[objectId];
    if (s == null) return const [];
    return List.unmodifiable(s.strokes);
  }

  _ObjectCanvasState _ensureObjectState(String objectId) {
    return _statesByObjectId.putIfAbsent(
      objectId,
      () => _ObjectCanvasState(
        regionColors: <String, Color>{},
        glitterRegions: <String>{},
        strokes: <BrushStroke>[],
        undoStack: <CanvasSnapshot>[],
        redoStack: <CanvasSnapshot>[],
      ),
    );
  }

  void selectObject(ColoringObject object) {
    _activeSketch = null;
    _isLoadingSketch = false;
    _currentObject = object;
    _activeStroke = null;
    _zoomScale = 1.0;
    _ensureObjectState(object.id);
    notifyListeners();
  }

  Future<void> openSketch(UserSketch sketch) async {
    _activeSketch = sketch;
    _activeStroke = null;
    _zoomScale = 1.0;

    if (_sketchStatesById.containsKey(sketch.id)) {
      _isLoadingSketch = false;
      notifyListeners();
      return;
    }

    _isLoadingSketch = true;
    notifyListeners();

    try {
      final bytes = sketch.imageBytes ?? await readLocalFileBytes(sketch.path);
      if (bytes == null) {
        _isLoadingSketch = false;
        notifyListeners();
        return;
      }
      final codec = await ui.instantiateImageCodec(
        bytes,
        targetWidth: _sketchWorkingSize,
        targetHeight: _sketchWorkingSize,
      );
      final frame = await codec.getNextFrame();
      final decoded = frame.image;
      final byteData = await decoded.toByteData(format: ui.ImageByteFormat.rawRgba);
      final w = decoded.width;
      final h = decoded.height;
      decoded.dispose();

      if (byteData == null) {
        _isLoadingSketch = false;
        notifyListeners();
        return;
      }

      final engine = SketchFloodFillEngine(
        width: w,
        height: h,
        sourceRgba: byteData.buffer.asUint8List(),
      );
      final fillImage = await _rgbaToUiImage(engine.fillRgbaBytes, w, h);
      final lineImage = await _rgbaToUiImage(engine.lineOverlayRgba, w, h);

      _sketchStatesById[sketch.id] = _SketchCanvasState(
        engine: engine,
        fillImage: fillImage,
        lineImage: lineImage,
      );
    } finally {
      _isLoadingSketch = false;
      notifyListeners();
    }
  }

  Future<void> openSketchFromRgba({
    required UserSketch sketch,
    required int width,
    required int height,
    required Uint8List rgbaBytes,
  }) async {
    _activeSketch = sketch;
    _activeStroke = null;
    _zoomScale = 1.0;

    final engine = SketchFloodFillEngine(
      width: width,
      height: height,
      sourceRgba: rgbaBytes,
    );
    final fillImage = await _rgbaToUiImage(engine.fillRgbaBytes, width, height);
    final lineImage = await _rgbaToUiImage(engine.lineOverlayRgba, width, height);
    _sketchStatesById[sketch.id] = _SketchCanvasState(
      engine: engine,
      fillImage: fillImage,
      lineImage: lineImage,
    );
    notifyListeners();
  }

  Future<void> setSketchLineStrength(SketchLineStrength strength) async {
    final s = _currentSketchState;
    if (s == null || s.engine.strength == strength) return;
    s.engine.rebuildLineMask(strength);
    final nextLine = await _rgbaToUiImage(
      s.engine.lineOverlayRgba,
      s.engine.width,
      s.engine.height,
    );
    s.lineImage = nextLine;
    notifyListeners();
  }

  static Future<ui.Image> _rgbaToUiImage(Uint8List rgba, int w, int h) {
    final completer = Completer<ui.Image>();
    ui.decodeImageFromPixels(
      rgba,
      w,
      h,
      ui.PixelFormat.rgba8888,
      completer.complete,
    );
    return completer.future;
  }

  void selectPalette(int index) {
    if (index < 0 || index >= _palettes.length) return;
    _selectedPaletteIndex = index;
    notifyListeners();
  }

  void selectColor(Color color, {bool isGlitter = false}) {
    _selectedColor = color;
    _isSelectedGlitter = isGlitter;
    if (_activeTool == PaintingTool.eraser || _activeTool == PaintingTool.pan) {
      _activeTool = PaintingTool.bucket;
    }
    _soundEffects.playFushSound();
    notifyListeners();
  }

  void applyMixedColor(Color color, {bool isGlitter = false}) {
    final mixesIdx = _palettes.indexWhere((p) => p.id == 'mixes');
    if (mixesIdx != -1) {
      final existing = List<Color>.from(_palettes[mixesIdx].colors);
      existing.removeWhere((c) => c.toARGB32() == color.toARGB32());
      existing.insert(0, color);
      if (existing.length > 16) {
        existing.removeRange(16, existing.length);
      }
      _palettes[mixesIdx] = _palettes[mixesIdx].copyWith(colors: existing);
      _selectedPaletteIndex = mixesIdx;
    }
    selectColor(color, isGlitter: isGlitter);
  }

  void selectTool(PaintingTool tool) {
    _activeTool = tool;
    _activeStroke = null;
    notifyListeners();
  }

  void selectBrushSize(BrushSize size) {
    _brushSize = size;
    if (_activeTool != PaintingTool.brush && _activeTool != PaintingTool.eraser) {
      _activeTool = PaintingTool.brush;
    }
    notifyListeners();
  }

  void toggleStayInLines() {
    _stayInLines = !_stayInLines;
    notifyListeners();
  }

  void updateZoomScale(double scale) {
    final clamped = scale.clamp(1.0, 5.0);
    if ((clamped - _zoomScale).abs() > 0.005) {
      _zoomScale = clamped;
      notifyListeners();
    }
  }

  void _pushVectorUndoSnapshot() {
    final state = _currentObjectState;
    state.undoStack.add(
      CanvasSnapshot(
        regionColors: Map<String, Color>.from(state.regionColors),
        glitterRegions: Set<String>.from(state.glitterRegions),
        strokes: List<BrushStroke>.from(state.strokes),
      ),
    );
    if (state.undoStack.length > 40) {
      state.undoStack.removeAt(0);
    }
    state.redoStack.clear();
  }

  void _pushSketchUndoSnapshot(_SketchCanvasState s) {
    s.undoStack.add(
      _SketchSnapshot(
        fillPixels: s.engine.captureFillSnapshot(),
        strokes: List<BrushStroke>.from(s.strokes),
      ),
    );
    if (s.undoStack.length > 18) {
      s.undoStack.removeAt(0);
    }
    s.redoStack.clear();
  }

  void handleCanvasTap(Offset canvasPoint) {
    if (canvasPoint.dx < 0 ||
        canvasPoint.dx > kColoringCanvasSize ||
        canvasPoint.dy < 0 ||
        canvasPoint.dy > kColoringCanvasSize) {
      return;
    }

    if (isSketchMode) {
      _handleSketchTap(canvasPoint);
      return;
    }

    final hit = _currentObject.hitTest(canvasPoint);
    if (hit == null) return;

    final state = _currentObjectState;

    if (_activeTool == PaintingTool.bucket) {
      final currentColor = state.regionColors[hit.id] ?? hit.defaultColor;
      final alreadyGlitter = state.glitterRegions.contains(hit.id);
      if (currentColor.toARGB32() == _selectedColor.toARGB32() &&
          alreadyGlitter == _isSelectedGlitter) {
        _lastFillPoint = canvasPoint;
        _lastFillColor = _selectedColor;
        _lastFillIsGlitter = _isSelectedGlitter;
        _fillRippleTick++;
        _soundEffects.playFushSound();
        notifyListeners();
        return;
      }
      _pushVectorUndoSnapshot();
      state.regionColors[hit.id] = _selectedColor;
      if (_isSelectedGlitter) {
        state.glitterRegions.add(hit.id);
      } else {
        state.glitterRegions.remove(hit.id);
      }
      _lastFillPoint = canvasPoint;
      _lastFillColor = _selectedColor;
      _lastFillIsGlitter = _isSelectedGlitter;
      _fillRippleTick++;
      _soundEffects.playFushSound();
      notifyListeners();
    } else if (_activeTool == PaintingTool.eraser) {
      if (state.regionColors.containsKey(hit.id) ||
          state.glitterRegions.contains(hit.id)) {
        _pushVectorUndoSnapshot();
        state.regionColors.remove(hit.id);
        state.glitterRegions.remove(hit.id);
        _lastFillPoint = canvasPoint;
        _lastFillColor = const Color(0xFFFFFFFF);
        _lastFillIsGlitter = false;
        _fillRippleTick++;
        notifyListeners();
      }
    }
  }

  Future<void> _handleSketchTap(Offset canvasPoint) async {
    final s = _currentSketchState;
    if (s == null) return;
    if (_activeTool != PaintingTool.bucket && _activeTool != PaintingTool.eraser) {
      return;
    }

    final isBucket = _activeTool == PaintingTool.bucket;
    final fillColor = isBucket ? _selectedColor : const Color(0xFFFFFFFF);
    final useGlitter = isBucket && _isSelectedGlitter;

    final (px, py) = s.engine.canvasToPixel(canvasPoint, kColoringCanvasSize);
    final before = s.engine.captureFillSnapshot();
    final changed = s.engine.floodFill(px, py, fillColor, isGlitter: useGlitter);
    if (!changed) return;

    s.undoStack.add(
      _SketchSnapshot(
        fillPixels: before,
        strokes: List<BrushStroke>.from(s.strokes),
      ),
    );
    if (s.undoStack.length > 18) {
      s.undoStack.removeAt(0);
    }
    s.redoStack.clear();
    s.hasEdits = true;

    s.fillImage = await _rgbaToUiImage(
      s.engine.fillRgbaBytes,
      s.engine.width,
      s.engine.height,
    );
    _lastFillPoint = canvasPoint;
    _lastFillColor = fillColor;
    _lastFillIsGlitter = useGlitter;
    _fillRippleTick++;
    if (isBucket) {
      _soundEffects.playFushSound();
    }
    notifyListeners();
  }

  void startStroke(Offset canvasPoint) {
    if (_activeTool != PaintingTool.brush && _activeTool != PaintingTool.eraser) {
      return;
    }
    String? clipId;
    if (!isSketchMode && _stayInLines && _activeTool == PaintingTool.brush) {
      final hit = _currentObject.hitTest(canvasPoint);
      clipId = hit?.id;
    }

    final isEraser = _activeTool == PaintingTool.eraser;
    _activeStroke = BrushStroke(
      points: [canvasPoint],
      color: isEraser ? const Color(0xFFFFFFFF) : _selectedColor,
      strokeWidth: isEraser
          ? _brushSize.canvasStrokeWidth * 1.25
          : _brushSize.canvasStrokeWidth,
      isEraser: isEraser,
      isGlitter: !isEraser && _isSelectedGlitter,
      clipRegionId: clipId,
    );
    notifyListeners();
  }

  void appendStrokePoint(Offset canvasPoint) {
    final current = _activeStroke;
    if (current == null) return;
    if (current.points.isNotEmpty &&
        (current.points.last - canvasPoint).distance < 2.2) {
      return;
    }
    _activeStroke = current.copyWithPoint(canvasPoint);
    notifyListeners();
  }

  void endStroke() {
    final finished = _activeStroke;
    if (finished == null) return;
    _activeStroke = null;

    if (isSketchMode) {
      final s = _currentSketchState;
      if (s == null) return;
      _pushSketchUndoSnapshot(s);
      s.strokes.add(finished);
      s.hasEdits = true;
      notifyListeners();
      return;
    }

    final state = _currentObjectState;
    _pushVectorUndoSnapshot();
    state.strokes.add(finished);
    notifyListeners();
  }

  void cancelActiveStroke() {
    if (_activeStroke == null) return;
    _activeStroke = null;
    notifyListeners();
  }

  Future<void> undo() async {
    if (isSketchMode) {
      final s = _currentSketchState;
      if (s == null || s.undoStack.isEmpty) return;
      s.redoStack.add(
        _SketchSnapshot(
          fillPixels: s.engine.captureFillSnapshot(),
          strokes: List<BrushStroke>.from(s.strokes),
        ),
      );
      final prev = s.undoStack.removeLast();
      s.engine.restoreFillSnapshot(prev.fillPixels);
      s.strokes
        ..clear()
        ..addAll(prev.strokes);
      s.fillImage = await _rgbaToUiImage(
        s.engine.fillRgbaBytes,
        s.engine.width,
        s.engine.height,
      );
      notifyListeners();
      return;
    }

    final state = _currentObjectState;
    if (state.undoStack.isEmpty) return;

    state.redoStack.add(
      CanvasSnapshot(
        regionColors: Map<String, Color>.from(state.regionColors),
        glitterRegions: Set<String>.from(state.glitterRegions),
        strokes: List<BrushStroke>.from(state.strokes),
      ),
    );
    final prev = state.undoStack.removeLast();
    state.regionColors
      ..clear()
      ..addAll(prev.regionColors);
    state.glitterRegions
      ..clear()
      ..addAll(prev.glitterRegions);
    state.strokes
      ..clear()
      ..addAll(prev.strokes);
    notifyListeners();
  }

  Future<void> redo() async {
    if (isSketchMode) {
      final s = _currentSketchState;
      if (s == null || s.redoStack.isEmpty) return;
      s.undoStack.add(
        _SketchSnapshot(
          fillPixels: s.engine.captureFillSnapshot(),
          strokes: List<BrushStroke>.from(s.strokes),
        ),
      );
      final next = s.redoStack.removeLast();
      s.engine.restoreFillSnapshot(next.fillPixels);
      s.strokes
        ..clear()
        ..addAll(next.strokes);
      s.fillImage = await _rgbaToUiImage(
        s.engine.fillRgbaBytes,
        s.engine.width,
        s.engine.height,
      );
      notifyListeners();
      return;
    }

    final state = _currentObjectState;
    if (state.redoStack.isEmpty) return;

    final next = state.redoStack.removeLast();
    state.undoStack.add(
      CanvasSnapshot(
        regionColors: Map<String, Color>.from(state.regionColors),
        glitterRegions: Set<String>.from(state.glitterRegions),
        strokes: List<BrushStroke>.from(state.strokes),
      ),
    );
    state.regionColors
      ..clear()
      ..addAll(next.regionColors);
    state.glitterRegions
      ..clear()
      ..addAll(next.glitterRegions);
    state.strokes
      ..clear()
      ..addAll(next.strokes);
    notifyListeners();
  }

  Future<void> clearCurrentObject() async {
    if (isSketchMode) {
      final s = _currentSketchState;
      if (s == null) return;
      _pushSketchUndoSnapshot(s);
      s.engine.clearFills();
      s.strokes.clear();
      s.hasEdits = false;
      _activeStroke = null;
      s.fillImage = await _rgbaToUiImage(
        s.engine.fillRgbaBytes,
        s.engine.width,
        s.engine.height,
      );
      notifyListeners();
      return;
    }

    final state = _currentObjectState;
    if (state.regionColors.isEmpty && state.strokes.isEmpty) return;
    _pushVectorUndoSnapshot();
    state.regionColors.clear();
    state.glitterRegions.clear();
    state.strokes.clear();
    _activeStroke = null;
    notifyListeners();
  }
}
