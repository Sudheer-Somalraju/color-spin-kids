import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:material_ui/material_ui.dart';

import '../../../../../domain/models/brush_stroke.dart';
import '../../../../../domain/models/coloring_object.dart';
import '../../../../../domain/models/painting_tool.dart';
import '../../../../../domain/utils/glitter_painter.dart';
import '../../view_models/studio_view_model.dart';
import 'paint_splash_overlay.dart';

/// Shared vector painter used by both the main zoomable canvas and picker cards.
class ColoringArtworkPainter extends CustomPainter {
  const ColoringArtworkPainter({
    required this.object,
    required this.regionColors,
    required this.strokes,
    this.glitterRegions = const {},
    this.activeStroke,
    this.outlineScale = 1.0,
    this.shimmerPhase = 0.0,
  });

  final ColoringObject object;
  final Map<String, Color> regionColors;
  final Set<String> glitterRegions;
  final List<BrushStroke> strokes;
  final BrushStroke? activeStroke;
  final double outlineScale;
  final double shimmerPhase;

  @override
  void paint(Canvas canvas, Size size) {
    final scaleX = size.width / kColoringCanvasSize;
    final scaleY = size.height / kColoringCanvasSize;
    final scale = math.min(scaleX, scaleY);
    final dx = (size.width - kColoringCanvasSize * scale) / 2;
    final dy = (size.height - kColoringCanvasSize * scale) / 2;

    canvas.save();
    canvas.translate(dx, dy);
    canvas.scale(scale, scale);

    canvas.clipRect(
      const Rect.fromLTWH(0, 0, kColoringCanvasSize, kColoringCanvasSize),
    );

    final fillPaint = Paint()..style = PaintingStyle.fill;
    for (var i = 0; i < object.regions.length; i++) {
      final region = object.regions[i];
      final color = regionColors[region.id] ?? region.defaultColor;
      if (glitterRegions.contains(region.id)) {
        GlitterPainter.paintGlitterRegion(
          canvas: canvas,
          clipPath: region.path,
          baseColor: color,
          shimmerPhase: shimmerPhase,
          seed: i + 1,
        );
      } else {
        fillPaint.color = color;
        canvas.drawPath(region.path, fillPaint);
      }
    }

    for (final stroke in strokes) {
      _drawStroke(canvas, stroke, object, shimmerPhase);
    }
    if (activeStroke != null) {
      _drawStroke(canvas, activeStroke!, object, shimmerPhase);
    }

    final outlinePaint = Paint()
      ..style = PaintingStyle.stroke
      ..color = const Color(0xFF232533)
      ..strokeWidth = 8.5 * outlineScale
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    for (final region in object.regions) {
      if (region.drawOutline) {
        canvas.drawPath(region.path, outlinePaint);
      }
    }

    for (final detail in object.detailLines) {
      final p = Paint()
        ..color = detail.color
        ..style = detail.fill ? PaintingStyle.fill : PaintingStyle.stroke
        ..strokeWidth = detail.strokeWidth * outlineScale
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round;
      canvas.drawPath(detail.path, p);
    }

    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant ColoringArtworkPainter oldDelegate) {
    return oldDelegate.object.id != object.id ||
        oldDelegate.regionColors != regionColors ||
        oldDelegate.glitterRegions != glitterRegions ||
        oldDelegate.strokes != strokes ||
        oldDelegate.activeStroke != activeStroke ||
        oldDelegate.outlineScale != outlineScale ||
        oldDelegate.shimmerPhase != shimmerPhase;
  }
}

/// Painter for user-uploaded sketches: renders flood-fill layer -> brush strokes -> crisp ink outlines on top!
class SketchArtworkPainter extends CustomPainter {
  const SketchArtworkPainter({
    required this.fillImage,
    required this.lineImage,
    required this.strokes,
    this.activeStroke,
    this.shimmerPhase = 0.0,
  });

  final ui.Image fillImage;
  final ui.Image lineImage;
  final List<BrushStroke> strokes;
  final BrushStroke? activeStroke;
  final double shimmerPhase;

  @override
  void paint(Canvas canvas, Size size) {
    final destRect = Rect.fromLTWH(0, 0, size.width, size.height);
    final fillSrc = Rect.fromLTWH(
      0,
      0,
      fillImage.width.toDouble(),
      fillImage.height.toDouble(),
    );
    final lineSrc = Rect.fromLTWH(
      0,
      0,
      lineImage.width.toDouble(),
      lineImage.height.toDouble(),
    );

    canvas.drawImageRect(
      fillImage,
      fillSrc,
      destRect,
      Paint()..filterQuality = FilterQuality.low,
    );

    final scale = math.min(size.width, size.height) / kColoringCanvasSize;
    canvas.save();
    canvas.scale(scale, scale);
    canvas.clipRect(
      const Rect.fromLTWH(0, 0, kColoringCanvasSize, kColoringCanvasSize),
    );
    for (final stroke in strokes) {
      _drawStroke(canvas, stroke, null, shimmerPhase);
    }
    if (activeStroke != null) {
      _drawStroke(canvas, activeStroke!, null, shimmerPhase);
    }
    canvas.restore();

    canvas.drawImageRect(
      lineImage,
      lineSrc,
      destRect,
      Paint()..filterQuality = FilterQuality.medium,
    );
  }

  @override
  bool shouldRepaint(covariant SketchArtworkPainter oldDelegate) {
    return oldDelegate.fillImage != fillImage ||
        oldDelegate.lineImage != lineImage ||
        oldDelegate.strokes != strokes ||
        oldDelegate.activeStroke != activeStroke ||
        oldDelegate.shimmerPhase != shimmerPhase;
  }
}

void _drawStroke(
  Canvas canvas,
  BrushStroke stroke,
  ColoringObject? object,
  double shimmerPhase,
) {
  if (stroke.points.isEmpty) return;

  canvas.save();
  if (stroke.clipRegionId != null && object != null) {
    final region = object.regionById(stroke.clipRegionId!);
    if (region != null) {
      canvas.clipPath(region.path);
    }
  }

  final strokeBaseColor = stroke.isGlitter
      ? Color.lerp(stroke.color, const Color(0xFF140B29), 0.24)!
      : stroke.color;

  final paint = Paint()
    ..color = strokeBaseColor
    ..strokeWidth = stroke.strokeWidth
    ..strokeCap = StrokeCap.round
    ..strokeJoin = StrokeJoin.round
    ..style = PaintingStyle.stroke;

  if (stroke.points.length == 1) {
    canvas.drawCircle(
      stroke.points.first,
      stroke.strokeWidth / 2,
      paint..style = PaintingStyle.fill,
    );
  } else {
    final path = Path()..moveTo(stroke.points.first.dx, stroke.points.first.dy);
    for (var i = 1; i < stroke.points.length - 1; i++) {
      final mid = Offset(
        (stroke.points[i].dx + stroke.points[i + 1].dx) / 2,
        (stroke.points[i].dy + stroke.points[i + 1].dy) / 2,
      );
      path.quadraticBezierTo(
        stroke.points[i].dx,
        stroke.points[i].dy,
        mid.dx,
        mid.dy,
      );
    }
    path.lineTo(stroke.points.last.dx, stroke.points.last.dy);
    canvas.drawPath(path, paint);
  }

  if (stroke.isGlitter) {
    GlitterPainter.paintGlitterAlongStroke(
      canvas: canvas,
      points: stroke.points,
      baseColor: stroke.color,
      strokeWidth: stroke.strokeWidth,
      shimmerPhase: shimmerPhase,
    );
  }

  canvas.restore();
}

/// Interactive zoomable and pannable kids' coloring canvas for both vector objects & uploaded sketches.
class ColoringCanvas extends StatefulWidget {
  const ColoringCanvas({
    super.key,
    required this.viewModel,
    required this.exportBoundaryKey,
  });

  final StudioViewModel viewModel;
  final GlobalKey exportBoundaryKey;

  @override
  State<ColoringCanvas> createState() => _ColoringCanvasState();
}

class _ColoringCanvasState extends State<ColoringCanvas>
    with TickerProviderStateMixin {
  double _scale = 1.0;
  Offset _offset = Offset.zero;

  double _gestureStartScale = 1.0;
  Offset _gestureStartOffset = Offset.zero;
  Offset _gestureStartFocal = Offset.zero;
  bool _isPinchOrPan = false;

  String _lastCanvasKeyId = '';
  int _lastRippleTick = 0;

  late final AnimationController _rippleController;
  late final AnimationController _shimmerController;

  @override
  void initState() {
    super.initState();
    _lastCanvasKeyId = widget.viewModel.activeCanvasKeyId;
    _rippleController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 420),
    );
    _shimmerController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2200),
    );
    _syncShimmerAnimation();
    widget.viewModel.addListener(_onViewModelChanged);
  }

  @override
  void dispose() {
    widget.viewModel.removeListener(_onViewModelChanged);
    _rippleController.dispose();
    _shimmerController.dispose();
    super.dispose();
  }

  void _syncShimmerAnimation() {
    if (widget.viewModel.hasAnyGlitter) {
      if (!_shimmerController.isAnimating) {
        _shimmerController.repeat();
      }
    } else {
      if (_shimmerController.isAnimating) {
        _shimmerController.stop();
      }
    }
  }

  void _onViewModelChanged() {
    if (widget.viewModel.activeCanvasKeyId != _lastCanvasKeyId) {
      _lastCanvasKeyId = widget.viewModel.activeCanvasKeyId;
      setState(() {
        _scale = 1.0;
        _offset = Offset.zero;
      });
    }
    if (widget.viewModel.fillRippleTick != _lastRippleTick) {
      _lastRippleTick = widget.viewModel.fillRippleTick;
      _rippleController.forward(from: 0.0);
    }
    _syncShimmerAnimation();
  }

  Offset _clampOffset(
    Offset rawOffset,
    double scale,
    Size viewportSize,
    double boardSide,
  ) {
    if (scale <= 1.01) return Offset.zero;
    final scaledBoard = boardSide * scale;
    final maxDx = math.max(0.0, (scaledBoard - viewportSize.width) / 2 + 48.0);
    final maxDy = math.max(0.0, (scaledBoard - viewportSize.height) / 2 + 48.0);
    return Offset(
      rawOffset.dx.clamp(-maxDx, maxDx),
      rawOffset.dy.clamp(-maxDy, maxDy),
    );
  }

  Offset _viewportToCanvasPoint(
    Offset localPoint,
    Size viewportSize,
    double boardSide,
  ) {
    final center = Offset(viewportSize.width / 2, viewportSize.height / 2);
    final unshifted = (localPoint - center - _offset) / _scale;
    final boardOriginPoint = Offset(
      unshifted.dx + boardSide / 2,
      unshifted.dy + boardSide / 2,
    );
    final normX = (boardOriginPoint.dx / boardSide) * kColoringCanvasSize;
    final normY = (boardOriginPoint.dy / boardSide) * kColoringCanvasSize;
    return Offset(normX, normY);
  }

  void _zoomBy(double factor, Size viewportSize, double boardSide) {
    setState(() {
      _scale = (_scale * factor).clamp(1.0, 5.0);
      _offset = _clampOffset(_offset * factor, _scale, viewportSize, boardSide);
    });
    widget.viewModel.updateZoomScale(_scale);
  }

  void _resetZoom() {
    setState(() {
      _scale = 1.0;
      _offset = Offset.zero;
    });
    widget.viewModel.updateZoomScale(1.0);
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: widget.viewModel,
      builder: (context, _) {
        if (widget.viewModel.isLoadingSketch) {
          return Container(
            decoration: BoxDecoration(
              color: const Color(0xFFF3EFE6),
              borderRadius: BorderRadius.circular(28),
              border: Border.all(color: const Color(0xFFE7DFCF), width: 2.5),
            ),
            child: const Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  CircularProgressIndicator(),
                  SizedBox(height: 12),
                  Text(
                    'Preparing your sketch...',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w800,
                      color: Color(0xFF232533),
                    ),
                  ),
                ],
              ),
            ),
          );
        }

        return LayoutBuilder(
          builder: (context, constraints) {
            final viewportSize = Size(constraints.maxWidth, constraints.maxHeight);
            final boardSide = math.max(
              180.0,
              math.min(viewportSize.width, viewportSize.height) - 16.0,
            );

            final fillImg = widget.viewModel.sketchFillImage;
            final lineImg = widget.viewModel.sketchLineImage;
            final renderSketch =
                widget.viewModel.isSketchMode && fillImg != null && lineImg != null;

            return Stack(
              children: [
                Positioned.fill(
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(28),
                    child: Container(
                      decoration: BoxDecoration(
                        color: const Color(0xFFF3EFE6),
                        borderRadius: BorderRadius.circular(28),
                        border: Border.all(
                          color: const Color(0xFFE7DFCF),
                          width: 2.5,
                        ),
                      ),
                      child: GestureDetector(
                        behavior: HitTestBehavior.opaque,
                        onTapUp: (details) {
                          final tool = widget.viewModel.activeTool;
                          if (tool == PaintingTool.pan) return;
                          final canvasPt = _viewportToCanvasPoint(
                            details.localPosition,
                            viewportSize,
                            boardSide,
                          );
                          if (tool == PaintingTool.bucket ||
                              tool == PaintingTool.eraser) {
                            widget.viewModel.handleCanvasTap(canvasPt);
                          } else if (tool == PaintingTool.brush) {
                            widget.viewModel.startStroke(canvasPt);
                            widget.viewModel.endStroke();
                          }
                        },
                        onScaleStart: (details) {
                          _gestureStartScale = _scale;
                          _gestureStartOffset = _offset;
                          _gestureStartFocal = details.localFocalPoint;

                          final tool = widget.viewModel.activeTool;
                          _isPinchOrPan =
                              details.pointerCount >= 2 || tool == PaintingTool.pan;

                          if (!_isPinchOrPan &&
                              (tool == PaintingTool.brush ||
                                  tool == PaintingTool.eraser)) {
                            final pt = _viewportToCanvasPoint(
                              details.localFocalPoint,
                              viewportSize,
                              boardSide,
                            );
                            widget.viewModel.startStroke(pt);
                          }
                        },
                        onScaleUpdate: (details) {
                          final tool = widget.viewModel.activeTool;
                          if (details.pointerCount >= 2 && !_isPinchOrPan) {
                            widget.viewModel.cancelActiveStroke();
                            _isPinchOrPan = true;
                            _gestureStartScale = _scale;
                            _gestureStartOffset = _offset;
                            _gestureStartFocal = details.localFocalPoint;
                          }

                          if (_isPinchOrPan) {
                            final nextScale =
                                (_gestureStartScale * details.scale).clamp(1.0, 5.0);
                            final center = Offset(
                              viewportSize.width / 2,
                              viewportSize.height / 2,
                            );
                            final focalRelative =
                                _gestureStartFocal - center - _gestureStartOffset;
                            final scaleRatio = nextScale / _gestureStartScale;
                            final rawOffset = details.localFocalPoint -
                                center -
                                (focalRelative * scaleRatio);

                            setState(() {
                              _scale = nextScale;
                              _offset = _clampOffset(
                                rawOffset,
                                nextScale,
                                viewportSize,
                                boardSide,
                              );
                            });
                            widget.viewModel.updateZoomScale(_scale);
                          } else if (tool == PaintingTool.brush ||
                              tool == PaintingTool.eraser) {
                            final pt = _viewportToCanvasPoint(
                              details.localFocalPoint,
                              viewportSize,
                              boardSide,
                            );
                            widget.viewModel.appendStrokePoint(pt);
                          }
                        },
                        onScaleEnd: (_) {
                          if (!_isPinchOrPan) {
                            widget.viewModel.endStroke();
                          }
                          _isPinchOrPan = false;
                        },
                        child: Center(
                          child: Transform(
                            alignment: Alignment.center,
                            transform: Matrix4.identity()
                              ..translateByDouble(_offset.dx, _offset.dy, 0.0, 1.0)
                              ..scaleByDouble(_scale, _scale, 1.0, 1.0),
                            child: Container(
                              width: boardSide,
                              height: boardSide,
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(20),
                                boxShadow: const [
                                  BoxShadow(
                                    color: Color(0x1F232533),
                                    blurRadius: 18,
                                    offset: Offset(0, 6),
                                  ),
                                ],
                              ),
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(20),
                                child: Stack(
                                  fit: StackFit.expand,
                                  children: [
                                    RepaintBoundary(
                                      key: widget.exportBoundaryKey,
                                      child: AnimatedBuilder(
                                        animation: _shimmerController,
                                        builder: (context, _) {
                                          final phase = widget.viewModel.hasAnyGlitter
                                              ? _shimmerController.value
                                              : 0.0;
                                          return CustomPaint(
                                            painter: renderSketch
                                                ? SketchArtworkPainter(
                                                    fillImage: fillImg,
                                                    lineImage: lineImg,
                                                    strokes: widget.viewModel.strokes,
                                                    activeStroke: widget
                                                        .viewModel.activeStroke,
                                                    shimmerPhase: phase,
                                                  )
                                                : ColoringArtworkPainter(
                                                    object: widget
                                                        .viewModel.currentObject,
                                                    regionColors: widget
                                                        .viewModel.regionColors,
                                                    glitterRegions: widget
                                                        .viewModel.glitterRegions,
                                                    strokes: widget.viewModel.strokes,
                                                    activeStroke: widget
                                                        .viewModel.activeStroke,
                                                    shimmerPhase: phase,
                                                  ),
                                          );
                                        },
                                      ),
                                    ),
                                    if (widget.viewModel.lastFillPoint != null)
                                      IgnorePointer(
                                        child: AnimatedBuilder(
                                          animation: _rippleController,
                                          builder: (context, _) {
                                            if (!_rippleController.isAnimating) {
                                              return const SizedBox.shrink();
                                            }
                                            return CustomPaint(
                                              painter: _CanvasFillSplashPainter(
                                                canvasPoint:
                                                    widget.viewModel.lastFillPoint!,
                                                color: widget.viewModel.lastFillColor ??
                                                    widget.viewModel.selectedColor,
                                                progress: _rippleController.value,
                                                seed: widget.viewModel.fillRippleTick,
                                                isGlitter: widget
                                                    .viewModel.lastFillIsGlitter,
                                              ),
                                            );
                                          },
                                        ),
                                      ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),

                // Floating Zoom Controls (top-right inside canvas frame)
                Positioned(
                  top: 12,
                  right: 12,
                  child: Container(
                    padding: const EdgeInsets.all(4),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.94),
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: const [
                        BoxShadow(
                          color: Color(0x18232533),
                          blurRadius: 10,
                          offset: Offset(0, 3),
                        ),
                      ],
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        _ZoomMiniButton(
                          icon: Icons.add_rounded,
                          tooltip: 'Zoom In',
                          onTap: _scale < 4.95
                              ? () => _zoomBy(1.4, viewportSize, boardSide)
                              : null,
                        ),
                        const SizedBox(height: 2),
                        GestureDetector(
                          onTap: _scale > 1.05 ? _resetZoom : null,
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 6,
                              vertical: 3,
                            ),
                            decoration: BoxDecoration(
                              color: _scale > 1.05
                                  ? const Color(0xFFFFF3C4)
                                  : Colors.transparent,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Text(
                              '${(_scale * 100).round()}%',
                              style: const TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.w800,
                                color: Color(0xFF232533),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 2),
                        _ZoomMiniButton(
                          icon: Icons.remove_rounded,
                          tooltip: 'Zoom Out',
                          onTap: _scale > 1.05
                              ? () => _zoomBy(1 / 1.4, viewportSize, boardSide)
                              : null,
                        ),
                        if (_scale > 1.05) ...[
                          const SizedBox(height: 2),
                          _ZoomMiniButton(
                            icon: Icons.fit_screen_rounded,
                            tooltip: 'Reset Zoom',
                            onTap: _resetZoom,
                          ),
                        ],
                      ],
                    ),
                  ),
                ),

                if (widget.viewModel.activeTool == PaintingTool.pan)
                  Positioned(
                    top: 12,
                    left: 12,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 7,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFF2E86FF),
                        borderRadius: BorderRadius.circular(18),
                      ),
                      child: const Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.pan_tool_rounded, color: Colors.white, size: 16),
                          SizedBox(width: 6),
                          Text(
                            'Drag or pinch to zoom',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 12,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
              ],
            );
          },
        );
      },
    );
  }
}

class _ZoomMiniButton extends StatelessWidget {
  const _ZoomMiniButton({
    required this.icon,
    required this.tooltip,
    required this.onTap,
  });

  final IconData icon;
  final String tooltip;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final enabled = onTap != null;
    return Tooltip(
      message: tooltip,
      child: Material(
        color: enabled ? const Color(0xFFF5F2FA) : Colors.transparent,
        borderRadius: BorderRadius.circular(14),
        child: InkWell(
          borderRadius: BorderRadius.circular(14),
          onTap: onTap,
          child: SizedBox(
            width: 38,
            height: 36,
            child: Icon(
              icon,
              size: 22,
              color: enabled ? const Color(0xFF232533) : const Color(0xFFBDBDC7),
            ),
          ),
        ),
      ),
    );
  }
}

class _CanvasFillSplashPainter extends CustomPainter {
  const _CanvasFillSplashPainter({
    required this.canvasPoint,
    required this.color,
    required this.progress,
    required this.seed,
    required this.isGlitter,
  });

  final Offset canvasPoint;
  final Color color;
  final double progress;
  final int seed;
  final bool isGlitter;

  @override
  void paint(Canvas canvas, Size size) {
    final scale = math.min(size.width, size.height) / kColoringCanvasSize;
    final center = Offset(canvasPoint.dx * scale, canvasPoint.dy * scale);
    PaintSplashPainter(
      center: center,
      color: color,
      progress: progress,
      maxRadius: isGlitter ? 66.0 : 58.0,
      seed: seed,
      isGlitter: isGlitter,
    ).paint(canvas, size);
  }

  @override
  bool shouldRepaint(covariant _CanvasFillSplashPainter oldDelegate) =>
      oldDelegate.progress != progress ||
      oldDelegate.canvasPoint != canvasPoint ||
      oldDelegate.seed != seed ||
      oldDelegate.isGlitter != isGlitter;
}
