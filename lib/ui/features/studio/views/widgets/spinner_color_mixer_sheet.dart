import 'dart:math' as math;
import 'package:material_ui/material_ui.dart';

import '../../../../../domain/utils/glitter_painter.dart';
import '../../../../../domain/utils/paint_color_mixer.dart';

/// Interactive rotating color-wheel spinner and 2-color RYB paint mixer for kids.
class SpinnerColorMixerSheet extends StatefulWidget {
  const SpinnerColorMixerSheet({
    super.key,
    required this.initialColor,
    required this.onColorPicked,
    this.initialGlitter = false,
  });

  final Color initialColor;
  final bool initialGlitter;
  final void Function(Color color, {bool isGlitter}) onColorPicked;

  @override
  State<SpinnerColorMixerSheet> createState() => _SpinnerColorMixerSheetState();
}

class _SpinnerColorMixerSheetState extends State<SpinnerColorMixerSheet>
    with SingleTickerProviderStateMixin {
  final math.Random _random = math.Random();

  double _wheelAngle = 0.0;
  double _shade = 0.0; // -1 (dark) .. 0 (vivid) .. +1 (light)
  bool _addGlitter = false;

  // Two-cup paint mixing bowl state (starts with classic Yellow + Blue -> Green!)
  bool _mixBowlActive = false;
  Color _cupA = const Color(0xFFFFE119); // Sunny Yellow
  Color _cupB = const Color(0xFF2962FF); // Sky Blue
  double _mixRatio = 0.5;
  int _activeCup = 0; // 0 = cupA, 1 = cupB

  // Gesture tracking for circular wheel rotation + flick spin
  double? _lastTouchAngle;
  double _angularVelocity = 0.0;

  late final AnimationController _spinController;
  double _spinStartAngle = 0.0;
  double _spinDelta = 0.0;

  @override
  void initState() {
    super.initState();
    _addGlitter = widget.initialGlitter;
    final hsl = HSLColor.fromColor(widget.initialColor);
    _wheelAngle = -(hsl.hue * math.pi / 180.0);
    _spinController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1150),
    )..addListener(() {
        final t = Curves.easeOutCubic.transform(_spinController.value);
        setState(() {
          _wheelAngle = _spinStartAngle + _spinDelta * t;
          if (_mixBowlActive) {
            _syncSpinnerIntoActiveCup();
          }
        });
      });
  }

  @override
  void dispose() {
    _spinController.dispose();
    super.dispose();
  }

  Color get _spinnerColor => PaintColorMixer.colorFromSpinner(
        wheelAngleRadians: _wheelAngle,
        shade: _shade,
      );

  Color get _mixedBowlColor =>
      PaintColorMixer.mixPaint(_cupA, _cupB, ratio: _mixRatio);

  Color get _activeResultColor =>
      _mixBowlActive ? _mixedBowlColor : _spinnerColor;

  void _syncSpinnerIntoActiveCup() {
    if (_activeCup == 0) {
      _cupA = _spinnerColor;
    } else {
      _cupB = _spinnerColor;
    }
  }

  void _triggerRandomSpin() {
    _spinController.stop();
    _spinStartAngle = _wheelAngle;
    // Spin 1.5 to 3.5 full rotations in a playful direction
    final turns = 1.6 + _random.nextDouble() * 2.0;
    final dir = _random.nextBool() ? 1.0 : -1.0;
    _spinDelta = dir * turns * math.pi * 2;
    _spinController.duration = const Duration(milliseconds: 1200);
    _spinController.forward(from: 0.0);
  }

  void _handleWheelPanStart(Offset localPosition, Size wheelSize) {
    _spinController.stop();
    final center = Offset(wheelSize.width / 2, wheelSize.height / 2);
    final delta = localPosition - center;
    if (delta.distance < 18) return;
    _lastTouchAngle = math.atan2(delta.dy, delta.dx);
    _angularVelocity = 0.0;
  }

  void _handleWheelPanUpdate(Offset localPosition, Size wheelSize) {
    final center = Offset(wheelSize.width / 2, wheelSize.height / 2);
    final delta = localPosition - center;
    if (delta.distance < 16) return;

    final currentAngle = math.atan2(delta.dy, delta.dx);
    if (_lastTouchAngle != null) {
      var diff = currentAngle - _lastTouchAngle!;
      // Wrap across -pi / pi boundary smoothly
      while (diff > math.pi) {
        diff -= math.pi * 2;
      }
      while (diff < -math.pi) {
        diff += math.pi * 2;
      }
      _angularVelocity = diff;
      setState(() {
        _wheelAngle += diff;
        if (_mixBowlActive) {
          _syncSpinnerIntoActiveCup();
        }
      });
    }
    _lastTouchAngle = currentAngle;
  }

  void _handleWheelPanEnd() {
    _lastTouchAngle = null;
    // Add playful inertial coast if the kid flicked the spinner quickly
    if (_angularVelocity.abs() > 0.09) {
      _spinStartAngle = _wheelAngle;
      _spinDelta = (_angularVelocity * 14.0).clamp(-math.pi * 4, math.pi * 4);
      _spinController.duration = const Duration(milliseconds: 780);
      _spinController.forward(from: 0.0);
    }
    _angularVelocity = 0.0;
  }

  @override
  Widget build(BuildContext context) {
    final resultColor = _activeResultColor;
    final colorName = PaintColorMixer.friendlyName(resultColor);
    final buttonTextColor =
        resultColor.computeLuminance() > 0.60 ? const Color(0xFF232533) : Colors.white;

    final maxSheetHeight = MediaQuery.sizeOf(context).height * 0.90;

    return SafeArea(
      top: false,
      child: ConstrainedBox(
        constraints: BoxConstraints(maxHeight: maxSheetHeight),
        child: Container(
          decoration: const BoxDecoration(
            color: Color(0xFFFFFBF2),
            borderRadius: BorderRadius.vertical(top: Radius.circular(32)),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const SizedBox(height: 10),
              // Drag handle
              Container(
                width: 48,
                height: 5,
                decoration: BoxDecoration(
                  color: const Color(0xFFD9D2C5),
                  borderRadius: BorderRadius.circular(3),
                ),
              ),
              const SizedBox(height: 8),

              // Header with live color badge + close button
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Row(
                  children: [
                    const Icon(
                      Icons.palette_rounded,
                      color: Color(0xFFFF5A5F),
                      size: 28,
                    ),
                    const SizedBox(width: 8),
                    const Expanded(
                      child: Text(
                        'Color Spinner Mixer',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w900,
                          color: Color(0xFF232533),
                        ),
                      ),
                    ),
                    IconButton(
                      onPressed: () => Navigator.of(context).pop(),
                      icon: const Icon(Icons.close_rounded, size: 26),
                      tooltip: 'Close',
                    ),
                  ],
                ),
              ),

              // Scrollable spinner + shade + mix bowl middle section
              Flexible(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(20, 4, 20, 12),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // Mode switcher: Single Spin vs Mix 2 Colors
                      Container(
                        padding: const EdgeInsets.all(4),
                        decoration: BoxDecoration(
                          color: const Color(0xFFF1EBDD),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Row(
                          children: [
                            Expanded(
                              child: _ModeTab(
                                label: 'Spin Color',
                                icon: Icons.autorenew_rounded,
                                selected: !_mixBowlActive,
                                onTap: () =>
                                    setState(() => _mixBowlActive = false),
                              ),
                            ),
                            Expanded(
                              child: _ModeTab(
                                label: 'Mix 2 Colors',
                                icon: Icons.blender_rounded,
                                selected: _mixBowlActive,
                                onTap: () => setState(() {
                                  _mixBowlActive = true;
                                  _syncSpinnerIntoActiveCup();
                                }),
                              ),
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 12),

                      // Interactive Rotating Color Wheel Spinner
                      LayoutBuilder(
                        builder: (context, constraints) {
                          final maxWheel = _mixBowlActive ? 196.0 : 244.0;
                          final wheelDiameter =
                              math.min(constraints.maxWidth - 24, maxWheel);
                          final wheelSize = Size(wheelDiameter, wheelDiameter);
                          final hubSize = _mixBowlActive ? 66.0 : 76.0;

                          return Column(
                            children: [
                              // Pointer triangle sitting at 12 o'clock
                              CustomPaint(
                                size: const Size(30, 18),
                                painter: _PointerArrowPainter(
                                  color: _spinnerColor,
                                ),
                              ),
                              const SizedBox(height: 2),
                              SizedBox(
                                width: wheelDiameter,
                                height: wheelDiameter,
                                child: Stack(
                                  alignment: Alignment.center,
                                  children: [
                                    GestureDetector(
                                      key: const Key('color_spinner_wheel'),
                                      onPanStart: (d) => _handleWheelPanStart(
                                        d.localPosition,
                                        wheelSize,
                                      ),
                                      onPanUpdate: (d) => _handleWheelPanUpdate(
                                        d.localPosition,
                                        wheelSize,
                                      ),
                                      onPanEnd: (_) => _handleWheelPanEnd(),
                                      child: CustomPaint(
                                        size: wheelSize,
                                        painter: _SpinnerWheelPainter(
                                          angle: _wheelAngle,
                                          shade: _shade,
                                        ),
                                      ),
                                    ),
                                    // Center "SPIN!" button hub
                                    GestureDetector(
                                      key: const Key('spin_random_button'),
                                      onTap: _triggerRandomSpin,
                                      child: Container(
                                        width: hubSize,
                                        height: hubSize,
                                        decoration: BoxDecoration(
                                          color: Colors.white,
                                          shape: BoxShape.circle,
                                          border: Border.all(
                                            color: const Color(0xFF232533),
                                            width: 3.5,
                                          ),
                                          boxShadow: const [
                                            BoxShadow(
                                              color: Color(0x28232533),
                                              blurRadius: 10,
                                              offset: Offset(0, 4),
                                            ),
                                          ],
                                        ),
                                        child: Column(
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          children: [
                                            Icon(
                                              Icons.rotate_right_rounded,
                                              color: _spinnerColor
                                                          .computeLuminance() >
                                                      0.85
                                                  ? const Color(0xFF232533)
                                                  : _spinnerColor,
                                              size: _mixBowlActive ? 24 : 28,
                                            ),
                                            const Text(
                                              'SPIN!',
                                              style: TextStyle(
                                                fontSize: 11,
                                                fontWeight: FontWeight.w900,
                                                color: Color(0xFF232533),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          );
                        },
                      ),

                      const SizedBox(height: 10),

                      // Kid-friendly Shade / Brightness bar (Dark <-> Bright <-> Pastel)
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(
                            color: const Color(0xFFEAE2D3),
                            width: 1.5,
                          ),
                        ),
                        child: Row(
                          children: [
                            const Icon(
                              Icons.nightlight_round,
                              size: 20,
                              color: Color(0xFF4A4E69),
                            ),
                            Expanded(
                              child: Slider(
                                value: _shade,
                                min: -0.9,
                                max: 0.9,
                                activeColor: const Color(0xFFFF8C00),
                                inactiveColor: const Color(0xFFEAE2D3),
                                onChanged: (v) {
                                  setState(() {
                                    _shade = v;
                                    if (_mixBowlActive) {
                                      _syncSpinnerIntoActiveCup();
                                    }
                                  });
                                },
                              ),
                            ),
                            const Icon(
                              Icons.wb_sunny_rounded,
                              size: 22,
                              color: Color(0xFFFFB703),
                            ),
                          ],
                        ),
                      ),

                      // 2-Color Paint Mixing Bowl when enabled
                      if (_mixBowlActive) ...[
                        const SizedBox(height: 10),
                        Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(24),
                            border: Border.all(
                              color: const Color(0xFFE7DFCF),
                              width: 2,
                            ),
                          ),
                          child: Column(
                            children: [
                              const Text(
                                'Tap a cup, then spin the wheel to mix paint!',
                                style: TextStyle(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w700,
                                  color: Color(0xFF56596D),
                                ),
                              ),
                              const SizedBox(height: 8),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  _PaintCupButton(
                                    label: 'Color 1',
                                    color: _cupA,
                                    isSelected: _activeCup == 0,
                                    onTap: () => setState(() => _activeCup = 0),
                                  ),
                                  const Padding(
                                    padding: EdgeInsets.symmetric(horizontal: 10),
                                    child: Text(
                                      '+',
                                      style: TextStyle(
                                        fontSize: 22,
                                        fontWeight: FontWeight.w900,
                                        color: Color(0xFF56596D),
                                      ),
                                    ),
                                  ),
                                  _PaintCupButton(
                                    label: 'Color 2',
                                    color: _cupB,
                                    isSelected: _activeCup == 1,
                                    onTap: () => setState(() => _activeCup = 1),
                                  ),
                                  const Padding(
                                    padding: EdgeInsets.symmetric(horizontal: 10),
                                    child: Text(
                                      '=',
                                      style: TextStyle(
                                        fontSize: 22,
                                        fontWeight: FontWeight.w900,
                                        color: Color(0xFF56596D),
                                      ),
                                    ),
                                  ),
                                  Column(
                                    children: [
                                      Container(
                                        width: 54,
                                        height: 54,
                                        decoration: BoxDecoration(
                                          color: _mixedBowlColor,
                                          shape: BoxShape.circle,
                                          border: Border.all(
                                            color: const Color(0xFF232533),
                                            width: 3,
                                          ),
                                          boxShadow: [
                                            BoxShadow(
                                              color: _mixedBowlColor
                                                  .withValues(alpha: 0.4),
                                              blurRadius: 10,
                                              offset: const Offset(0, 4),
                                            ),
                                          ],
                                        ),
                                        child: Icon(
                                          Icons.auto_awesome_rounded,
                                          color: _mixedBowlColor
                                                      .computeLuminance() >
                                                  0.6
                                              ? const Color(0xFF232533)
                                              : Colors.white,
                                          size: 24,
                                        ),
                                      ),
                                      const SizedBox(height: 4),
                                      const Text(
                                        'Mix!',
                                        style: TextStyle(
                                          fontSize: 12,
                                          fontWeight: FontWeight.w900,
                                          color: Color(0xFF232533),
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                              const SizedBox(height: 4),
                              // Mix amount slider
                              Row(
                                children: [
                                  Container(
                                    width: 16,
                                    height: 16,
                                    decoration: BoxDecoration(
                                      color: _cupA,
                                      shape: BoxShape.circle,
                                      border: Border.all(
                                        color: const Color(0xFF232533),
                                      ),
                                    ),
                                  ),
                                  Expanded(
                                    child: Slider(
                                      value: _mixRatio,
                                      min: 0.0,
                                      max: 1.0,
                                      activeColor: _mixedBowlColor,
                                      onChanged: (v) =>
                                          setState(() => _mixRatio = v),
                                    ),
                                  ),
                                  Container(
                                    width: 16,
                                    height: 16,
                                    decoration: BoxDecoration(
                                      color: _cupB,
                                      shape: BoxShape.circle,
                                      border: Border.all(
                                        color: const Color(0xFF232533),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ),

              // Always-visible pinned footer with live color preview + Glitter toggle + Use button
              Container(
                padding: const EdgeInsets.fromLTRB(18, 10, 18, 16),
                decoration: const BoxDecoration(
                  color: Colors.white,
                  border: Border(
                    top: BorderSide(color: Color(0xFFECE4D5), width: 1.5),
                  ),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 50,
                      height: 50,
                      decoration: BoxDecoration(
                        color: resultColor,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                          color: const Color(0xFF232533),
                          width: 2.5,
                        ),
                      ),
                      child: _addGlitter
                          ? ClipRRect(
                              borderRadius: BorderRadius.circular(13),
                              child: CustomPaint(
                                painter: GlitterSwatchOverlayPainter(
                                  baseColor: resultColor,
                                ),
                              ),
                            )
                          : null,
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            _addGlitter ? 'Glitter $colorName' : colorName,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w900,
                              color: Color(0xFF232533),
                            ),
                          ),
                          const SizedBox(height: 4),
                          GestureDetector(
                            key: const Key('mixer_glitter_toggle'),
                            onTap: () => setState(() => _addGlitter = !_addGlitter),
                            child: AnimatedContainer(
                              duration: const Duration(milliseconds: 160),
                              padding: const EdgeInsets.symmetric(
                                horizontal: 10,
                                vertical: 4,
                              ),
                              decoration: BoxDecoration(
                                color: _addGlitter
                                    ? const Color(0xFFFAE8FF)
                                    : const Color(0xFFF4F1EA),
                                borderRadius: BorderRadius.circular(14),
                                border: Border.all(
                                  color: _addGlitter
                                      ? const Color(0xFFD946EF)
                                      : const Color(0xFFDCD6C8),
                                  width: 1.5,
                                ),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Icon(
                                    Icons.auto_awesome_rounded,
                                    size: 14,
                                    color: _addGlitter
                                        ? const Color(0xFFD946EF)
                                        : const Color(0xFF6B6E82),
                                  ),
                                  const SizedBox(width: 4),
                                  Text(
                                    _addGlitter ? 'Glitter ON' : 'Add Glitter',
                                    style: TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w800,
                                      color: _addGlitter
                                          ? const Color(0xFFA21CAF)
                                          : const Color(0xFF56596D),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 8),
                    FilledButton.icon(
                      key: const Key('use_mixed_color_button'),
                      style: FilledButton.styleFrom(
                        backgroundColor: resultColor,
                        foregroundColor: buttonTextColor,
                        side: BorderSide(
                          color: resultColor.computeLuminance() > 0.85
                              ? const Color(0xFF232533)
                              : Colors.transparent,
                          width: 2,
                        ),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 14,
                        ),
                      ),
                      onPressed: () {
                        widget.onColorPicked(resultColor, isGlitter: _addGlitter);
                        Navigator.of(context).pop();
                      },
                      icon: Icon(
                        _addGlitter
                            ? Icons.auto_awesome_rounded
                            : Icons.check_circle_rounded,
                      ),
                      label: const Text('Use'),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ModeTab extends StatelessWidget {
  const _ModeTab({
    required this.label,
    required this.icon,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final IconData icon;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: const EdgeInsets.symmetric(vertical: 9),
        decoration: BoxDecoration(
          color: selected ? Colors.white : Colors.transparent,
          borderRadius: BorderRadius.circular(16),
          boxShadow: selected
              ? const [
                  BoxShadow(
                    color: Color(0x14232533),
                    blurRadius: 6,
                    offset: Offset(0, 2),
                  ),
                ]
              : const [],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              size: 18,
              color: selected ? const Color(0xFFFF5A5F) : const Color(0xFF6B6E82),
            ),
            const SizedBox(width: 6),
            Text(
              label,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w800,
                color: selected ? const Color(0xFF232533) : const Color(0xFF6B6E82),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _PaintCupButton extends StatelessWidget {
  const _PaintCupButton({
    required this.label,
    required this.color,
    required this.isSelected,
    required this.onTap,
  });

  final String label;
  final Color color;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          AnimatedContainer(
            duration: const Duration(milliseconds: 180),
            width: isSelected ? 56 : 48,
            height: isSelected ? 56 : 48,
            decoration: BoxDecoration(
              color: color,
              shape: BoxShape.circle,
              border: Border.all(
                color: isSelected
                    ? const Color(0xFFFF5A5F)
                    : const Color(0xFF232533),
                width: isSelected ? 4 : 2.5,
              ),
              boxShadow: isSelected
                  ? [
                      BoxShadow(
                        color: const Color(0xFFFF5A5F).withValues(alpha: 0.35),
                        blurRadius: 10,
                        offset: const Offset(0, 3),
                      ),
                    ]
                  : const [],
            ),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: TextStyle(
              fontSize: 12,
              fontWeight: isSelected ? FontWeight.w900 : FontWeight.w700,
              color: isSelected
                  ? const Color(0xFFFF5A5F)
                  : const Color(0xFF56596D),
            ),
          ),
        ],
      ),
    );
  }
}

class _PointerArrowPainter extends CustomPainter {
  const _PointerArrowPainter({required this.color});

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final path = Path()
      ..moveTo(size.width / 2, size.height)
      ..lineTo(3, 2)
      ..lineTo(size.width - 3, 2)
      ..close();

    canvas.drawPath(path, Paint()..color = color);
    canvas.drawPath(
      path,
      Paint()
        ..color = const Color(0xFF232533)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 3
        ..strokeJoin = StrokeJoin.round,
    );
  }

  @override
  bool shouldRepaint(covariant _PointerArrowPainter oldDelegate) =>
      oldDelegate.color != color;
}

class _SpinnerWheelPainter extends CustomPainter {
  const _SpinnerWheelPainter({
    required this.angle,
    required this.shade,
  });

  final double angle;
  final double shade;

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2 - 4;

    canvas.save();
    canvas.translate(center.dx, center.dy);
    canvas.rotate(angle);

    // Outer shadow ring
    canvas.drawCircle(
      Offset.zero,
      radius + 3,
      Paint()..color = const Color(0xFF232533),
    );

    // Smooth RYB artist rainbow gradient wheel shifted by current shade
    final shadedColors = PaintColorMixer.wheelColors
        .map((c) => PaintColorMixer.applyShade(c, shade))
        .toList();

    final rect = Rect.fromCircle(center: Offset.zero, radius: radius);
    final wheelPaint = Paint()
      ..shader = SweepGradient(
        startAngle: 0,
        endAngle: math.pi * 2,
        colors: shadedColors,
        stops: PaintColorMixer.wheelStops,
        transform: const GradientRotation(-math.pi / 2),
      ).createShader(rect);

    canvas.drawCircle(Offset.zero, radius, wheelPaint);

    // Playful radial spokes & tactile grip dots around rim so rotation is unmistakably clear!
    final spokePaint = Paint()
      ..color = Colors.white.withValues(alpha: 0.45)
      ..strokeWidth = 2.0;

    final pegPaint = Paint()..color = Colors.white.withValues(alpha: 0.88);
    final pegStroke = Paint()
      ..color = const Color(0xFF232533).withValues(alpha: 0.35)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5;

    const slices = 12;
    for (var i = 0; i < slices; i++) {
      final a = -math.pi / 2 + i * (math.pi * 2 / slices);
      canvas.drawLine(
        Offset(math.cos(a) * 38, math.sin(a) * 38),
        Offset(math.cos(a) * (radius - 2), math.sin(a) * (radius - 2)),
        spokePaint,
      );

      final pegAngle = a + (math.pi / slices);
      final pegPos = Offset(
        math.cos(pegAngle) * (radius - 13),
        math.sin(pegAngle) * (radius - 13),
      );
      canvas.drawCircle(pegPos, 5.5, pegPaint);
      canvas.drawCircle(pegPos, 5.5, pegStroke);
    }

    // Glossy inner rim highlight
    canvas.drawCircle(
      Offset.zero,
      radius - 2,
      Paint()
        ..color = Colors.white.withValues(alpha: 0.35)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 4,
    );

    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant _SpinnerWheelPainter oldDelegate) =>
      oldDelegate.angle != angle || oldDelegate.shade != shade;
}
