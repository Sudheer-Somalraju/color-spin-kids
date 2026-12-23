import 'package:material_ui/material_ui.dart';

import '../../../../data/repositories/artwork_repository.dart';
import '../../../../domain/models/brush_stroke.dart';
import '../../../../domain/models/color_palette.dart';
import '../../../../domain/models/coloring_object.dart';
import '../../../../domain/models/painting_tool.dart';

/// Holds the in-memory artwork state for a single coloring object so kids
/// don't lose their drawing when switching between objects!
class _ObjectCanvasState {
  _ObjectCanvasState({
    required this.regionColors,
    required this.strokes,
    required this.undoStack,
    required this.redoStack,
  });

  final Map<String, Color> regionColors;
  final List<BrushStroke> strokes;
  final List<CanvasSnapshot> undoStack;
  final List<CanvasSnapshot> redoStack;
}

/// ViewModel managing the entire kids' painting studio state.
class StudioViewModel extends ChangeNotifier {
  StudioViewModel({required ArtworkRepository artworkRepository})
      : _artworkRepository = artworkRepository,
        _palettes = List<ColorPalette>.from(artworkRepository.defaultPalettes()),
        _currentObject = artworkRepository.coloringObjects.first {
    _selectedColor = _palettes.first.colors.first;
    _ensureObjectState(_currentObject.id);
  }

  final ArtworkRepository _artworkRepository;
  final Map<String, _ObjectCanvasState> _statesByObjectId = {};

  final List<ColorPalette> _palettes;
  int _selectedPaletteIndex = 0;

  ColoringObject _currentObject;
  Color _selectedColor = const Color(0xFFFF3B30);
  PaintingTool _activeTool = PaintingTool.bucket;
  BrushSize _brushSize = BrushSize.medium;
  bool _stayInLines = true;
  double _zoomScale = 1.0;

  /// Active stroke currently being drawn by the child's finger.
  BrushStroke? _activeStroke;

  /// Latest tap ripple feedback (canvas point + color + tick counter).
  Offset? _lastFillPoint;
  Color? _lastFillColor;
  int _fillRippleTick = 0;

  List<ColoringObject> get coloringObjects => _artworkRepository.coloringObjects;
  ColoringObject get currentObject => _currentObject;

  List<ColorPalette> get palettes => List.unmodifiable(_palettes);
  int get selectedPaletteIndex => _selectedPaletteIndex;
  ColorPalette get currentPalette => _palettes[_selectedPaletteIndex];

  Color get selectedColor => _selectedColor;
  PaintingTool get activeTool => _activeTool;
  BrushSize get brushSize => _brushSize;
  bool get stayInLines => _stayInLines;
  double get zoomScale => _zoomScale;

  BrushStroke? get activeStroke => _activeStroke;
  Offset? get lastFillPoint => _lastFillPoint;
  Color? get lastFillColor => _lastFillColor;
  int get fillRippleTick => _fillRippleTick;

  _ObjectCanvasState get _currentState => _ensureObjectState(_currentObject.id);

  Map<String, Color> get regionColors =>
      Map.unmodifiable(_currentState.regionColors);

  List<BrushStroke> get strokes => List.unmodifiable(_currentState.strokes);

  bool get canUndo => _currentState.undoStack.isNotEmpty;
  bool get canRedo => _currentState.redoStack.isNotEmpty;

  bool get hasAnyEdits =>
      _currentState.regionColors.isNotEmpty || _currentState.strokes.isNotEmpty;

  /// Returns saved region colors for any object (used for live picker previews).
  Map<String, Color> savedColorsFor(String objectId) {
    final s = _statesByObjectId[objectId];
    if (s == null) return const {};
    return Map.unmodifiable(s.regionColors);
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
        strokes: <BrushStroke>[],
        undoStack: <CanvasSnapshot>[],
        redoStack: <CanvasSnapshot>[],
      ),
    );
  }

  void selectObject(ColoringObject object) {
    if (_currentObject.id == object.id) return;
    _currentObject = object;
    _activeStroke = null;
    _zoomScale = 1.0;
    _ensureObjectState(object.id);
    notifyListeners();
  }

  void selectPalette(int index) {
    if (index < 0 || index >= _palettes.length) return;
    _selectedPaletteIndex = index;
    notifyListeners();
  }

  void selectColor(Color color) {
    _selectedColor = color;
    // If child picked a color while using Eraser or Pan, helpfully return to painting!
    if (_activeTool == PaintingTool.eraser || _activeTool == PaintingTool.pan) {
      _activeTool = PaintingTool.bucket;
    }
    notifyListeners();
  }

  /// Adds a freshly mixed spinner color to the "My Mixes" palette and selects it.
  void applyMixedColor(Color color) {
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
    selectColor(color);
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

  void _pushUndoSnapshot() {
    final state = _currentState;
    state.undoStack.add(
      CanvasSnapshot(
        regionColors: Map<String, Color>.from(state.regionColors),
        strokes: List<BrushStroke>.from(state.strokes),
      ),
    );
    if (state.undoStack.length > 40) {
      state.undoStack.removeAt(0);
    }
    state.redoStack.clear();
  }

  /// Handles a tap in normalized 1000x1000 coordinates for Bucket or Eraser.
  void handleCanvasTap(Offset canvasPoint) {
    if (canvasPoint.dx < 0 ||
        canvasPoint.dx > kColoringCanvasSize ||
        canvasPoint.dy < 0 ||
        canvasPoint.dy > kColoringCanvasSize) {
      return;
    }

    final hit = _currentObject.hitTest(canvasPoint);
    if (hit == null) return;

    final state = _currentState;

    if (_activeTool == PaintingTool.bucket) {
      final currentColor = state.regionColors[hit.id] ?? hit.defaultColor;
      if (currentColor.toARGB32() == _selectedColor.toARGB32()) {
        // Still show gentle visual feedback
        _lastFillPoint = canvasPoint;
        _lastFillColor = _selectedColor;
        _fillRippleTick++;
        notifyListeners();
        return;
      }
      _pushUndoSnapshot();
      state.regionColors[hit.id] = _selectedColor;
      _lastFillPoint = canvasPoint;
      _lastFillColor = _selectedColor;
      _fillRippleTick++;
      notifyListeners();
    } else if (_activeTool == PaintingTool.eraser) {
      if (state.regionColors.containsKey(hit.id)) {
        _pushUndoSnapshot();
        state.regionColors.remove(hit.id);
        _lastFillPoint = canvasPoint;
        _lastFillColor = const Color(0xFFFFFFFF);
        _fillRippleTick++;
        notifyListeners();
      }
    }
  }

  /// Starts a freehand brush or eraser stroke in normalized 1000x1000 space.
  void startStroke(Offset canvasPoint) {
    if (_activeTool != PaintingTool.brush && _activeTool != PaintingTool.eraser) {
      return;
    }
    String? clipId;
    if (_stayInLines && _activeTool == PaintingTool.brush) {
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

    final state = _currentState;
    _pushUndoSnapshot();
    state.strokes.add(finished);
    notifyListeners();
  }

  /// Cancels an active stroke (e.g. if a second finger lands for pinch-zoom).
  void cancelActiveStroke() {
    if (_activeStroke == null) return;
    _activeStroke = null;
    notifyListeners();
  }

  void undo() {
    final state = _currentState;
    if (state.undoStack.isEmpty) return;

    state.redoStack.add(
      CanvasSnapshot(
        regionColors: Map<String, Color>.from(state.regionColors),
        strokes: List<BrushStroke>.from(state.strokes),
      ),
    );
    final prev = state.undoStack.removeLast();
    state.regionColors
      ..clear()
      ..addAll(prev.regionColors);
    state.strokes
      ..clear()
      ..addAll(prev.strokes);
    notifyListeners();
  }

  void redo() {
    final state = _currentState;
    if (state.redoStack.isEmpty) return;

    final next = state.redoStack.removeLast();
    state.undoStack.add(
      CanvasSnapshot(
        regionColors: Map<String, Color>.from(state.regionColors),
        strokes: List<BrushStroke>.from(state.strokes),
      ),
    );
    state.regionColors
      ..clear()
      ..addAll(next.regionColors);
    state.strokes
      ..clear()
      ..addAll(next.strokes);
    notifyListeners();
  }

  void clearCurrentObject() {
    final state = _currentState;
    if (state.regionColors.isEmpty && state.strokes.isEmpty) return;
    _pushUndoSnapshot();
    state.regionColors.clear();
    state.strokes.clear();
    _activeStroke = null;
    notifyListeners();
  }
}
