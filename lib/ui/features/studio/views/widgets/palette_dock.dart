import 'dart:math' as math;
import 'package:material_ui/material_ui.dart';

import '../../../../../domain/utils/paint_color_mixer.dart';
import '../../view_models/studio_view_model.dart';
import 'paint_splash_overlay.dart';

/// Multi-palette color dock with chunky swatches and a rainbow Spinner Mixer button.
class PaletteDock extends StatelessWidget {
  const PaletteDock({
    super.key,
    required this.viewModel,
    required this.onOpenSpinnerMixer,
  });

  final StudioViewModel viewModel;
  final VoidCallback onOpenSpinnerMixer;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: viewModel,
      builder: (context, _) {
        final palettes = viewModel.palettes;
        final activePalette = viewModel.currentPalette;
        final selectedColor = viewModel.selectedColor;

        return Container(
          padding: const EdgeInsets.fromLTRB(0, 10, 0, 12),
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
            boxShadow: [
              BoxShadow(
                color: Color(0x14232533),
                blurRadius: 16,
                offset: Offset(0, -4),
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Palette theme switcher tabs
              SizedBox(
                height: 36,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 14),
                  itemCount: palettes.length,
                  separatorBuilder: (_, _) => const SizedBox(width: 8),
                  itemBuilder: (context, index) {
                    final palette = palettes[index];
                    final isSelected = index == viewModel.selectedPaletteIndex;
                    return GestureDetector(
                      onTap: () => viewModel.selectPalette(index),
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 180),
                        padding: const EdgeInsets.symmetric(horizontal: 12),
                        decoration: BoxDecoration(
                          color: isSelected
                              ? palette.accentColor
                              : const Color(0xFFF6F3EB),
                          borderRadius: BorderRadius.circular(18),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              palette.icon,
                              size: 16,
                              color: isSelected
                                  ? Colors.white
                                  : palette.accentColor,
                            ),
                            const SizedBox(width: 5),
                            Text(
                              palette.name,
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w800,
                                color: isSelected
                                    ? Colors.white
                                    : const Color(0xFF3E4155),
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),

              const SizedBox(height: 10),

              // Spinner Mixer launcher button + scrollable chunky color circles
              SizedBox(
                height: 60,
                child: Row(
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(left: 14, right: 10),
                      child: _SpinnerMixerLauncher(
                        selectedColor: selectedColor,
                        onTap: onOpenSpinnerMixer,
                      ),
                    ),
                    Expanded(
                      child: ListView.separated(
                        scrollDirection: Axis.horizontal,
                        padding: const EdgeInsets.only(right: 16),
                        itemCount: activePalette.colors.length,
                        separatorBuilder: (_, _) => const SizedBox(width: 10),
                        itemBuilder: (context, index) {
                          final color = activePalette.colors[index];
                          final isSelected =
                              color.toARGB32() == selectedColor.toARGB32();
                          return _ColorSwatchButton(
                            color: color,
                            isSelected: isSelected,
                            onSelectedWithCenter: (globalCenter) {
                              showColorSplashOverlay(
                                context,
                                globalCenter: globalCenter,
                                color: color,
                                maxRadius: 56.0,
                              );
                              viewModel.selectColor(color);
                            },
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _SpinnerMixerLauncher extends StatelessWidget {
  const _SpinnerMixerLauncher({
    required this.selectedColor,
    required this.onTap,
  });

  final Color selectedColor;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: 'Spin Color Mixer',
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          height: 54,
          padding: const EdgeInsets.symmetric(horizontal: 12),
          decoration: BoxDecoration(
            color: const Color(0xFFFFF5DA),
            borderRadius: BorderRadius.circular(27),
            border: Border.all(
              color: const Color(0xFFFFB703),
              width: 2.5,
            ),
            boxShadow: const [
              BoxShadow(
                color: Color(0x26FFB703),
                blurRadius: 8,
                offset: Offset(0, 3),
              ),
            ],
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              SizedBox(
                width: 34,
                height: 34,
                child: CustomPaint(
                  painter: _MiniWheelPainter(centerColor: selectedColor),
                ),
              ),
              const SizedBox(width: 7),
              const Text(
                'Mix',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w900,
                  color: Color(0xFF232533),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _MiniWheelPainter extends CustomPainter {
  const _MiniWheelPainter({required this.centerColor});

  final Color centerColor;

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2;

    final wheelPaint = Paint()
      ..shader = SweepGradient(
        startAngle: -math.pi / 2,
        endAngle: math.pi * 1.5,
        colors: PaintColorMixer.wheelColors,
        stops: PaintColorMixer.wheelStops,
      ).createShader(Rect.fromCircle(center: center, radius: radius));

    canvas.drawCircle(center, radius, wheelPaint);

    canvas.drawCircle(center, radius * 0.45, Paint()..color = Colors.white);
    canvas.drawCircle(center, radius * 0.32, Paint()..color = centerColor);
  }

  @override
  bool shouldRepaint(covariant _MiniWheelPainter oldDelegate) =>
      oldDelegate.centerColor != centerColor;
}

class _ColorSwatchButton extends StatelessWidget {
  const _ColorSwatchButton({
    required this.color,
    required this.isSelected,
    required this.onSelectedWithCenter,
  });

  final Color color;
  final bool isSelected;
  final ValueChanged<Offset> onSelectedWithCenter;

  @override
  Widget build(BuildContext context) {
    final isVeryLight = color.computeLuminance() > 0.85;
    final checkColor =
        color.computeLuminance() > 0.62 ? const Color(0xFF232533) : Colors.white;

    return GestureDetector(
      onTap: () {
        final renderObj = context.findRenderObject();
        if (renderObj is RenderBox) {
          final globalCenter = renderObj.localToGlobal(
            renderObj.size.center(Offset.zero),
          );
          onSelectedWithCenter(globalCenter);
        } else {
          onSelectedWithCenter(Offset.zero);
        }
      },
      child: Center(
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          curve: Curves.easeOutBack,
          width: isSelected ? 52 : 44,
          height: isSelected ? 52 : 44,
          decoration: BoxDecoration(
            color: color,
            shape: BoxShape.circle,
            border: Border.all(
              color: isSelected
                  ? const Color(0xFF232533)
                  : (isVeryLight
                      ? const Color(0xFFD5D2C8)
                      : Colors.white),
              width: isSelected ? 3.5 : 2.5,
            ),
            boxShadow: [
              BoxShadow(
                color: isSelected
                    ? color.withValues(alpha: 0.45)
                    : const Color(0x18232533),
                blurRadius: isSelected ? 10 : 4,
                offset: const Offset(0, 3),
              ),
            ],
          ),
          child: isSelected
              ? Icon(Icons.check_rounded, color: checkColor, size: 26)
              : null,
        ),
      ),
    );
  }
}
