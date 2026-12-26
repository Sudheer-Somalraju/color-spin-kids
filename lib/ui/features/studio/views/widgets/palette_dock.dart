import 'dart:math' as math;
import 'package:material_ui/material_ui.dart';

import '../../../../../domain/utils/glitter_painter.dart';
import '../../../../../domain/utils/paint_color_mixer.dart';
import '../../view_models/studio_view_model.dart';
import 'paint_splash_overlay.dart';

/// Multi-palette color dock with chunky swatches, Glitter paints, and Spinner Mixer button.
class PaletteDock extends StatelessWidget {
  const PaletteDock({
    super.key,
    required this.viewModel,
    required this.onOpenSpinnerMixer,
    this.verticalLayout = false,
  });

  final StudioViewModel viewModel;
  final VoidCallback onOpenSpinnerMixer;
  final bool verticalLayout;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: viewModel,
      builder: (context, _) {
        if (verticalLayout) {
          return _buildVerticalDesktopDock(context);
        }
        return _buildHorizontalMobileDock(context);
      },
    );
  }

  Widget _buildVerticalDesktopDock(BuildContext context) {
    final palettes = viewModel.palettes;
    final activePalette = viewModel.currentPalette;
    final selectedColor = viewModel.selectedColor;
    final isSelectedGlitter = viewModel.isSelectedGlitter;

    return Container(
      key: const Key('vertical_palette_dock'),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(26),
        border: Border.all(color: const Color(0xFFE7DFCF), width: 2),
        boxShadow: const [
          BoxShadow(
            color: Color(0x12232533),
            blurRadius: 14,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Wrap(
            spacing: 6,
            runSpacing: 6,
            children: [
              for (var index = 0; index < palettes.length; index++)
                _PaletteTabChip(
                  paletteIcon: palettes[index].icon,
                  label: palettes[index].name,
                  accentColor: palettes[index].accentColor,
                  isSelected: index == viewModel.selectedPaletteIndex,
                  onTap: () => viewModel.selectPalette(index),
                ),
            ],
          ),

          const SizedBox(height: 12),

          _SpinnerMixerLauncher(
            selectedColor: selectedColor,
            expanded: true,
            onTap: onOpenSpinnerMixer,
          ),

          const SizedBox(height: 12),

          Expanded(
            child: SingleChildScrollView(
              child: Center(
                child: Wrap(
                  spacing: 12,
                  runSpacing: 12,
                  alignment: WrapAlignment.center,
                  children: [
                    for (final color in activePalette.colors)
                      SizedBox(
                        width: 54,
                        height: 54,
                        child: _ColorSwatchButton(
                          color: color,
                          isGlitter: activePalette.isGlitter,
                          isSelected:
                              color.toARGB32() == selectedColor.toARGB32() &&
                                  activePalette.isGlitter == isSelectedGlitter,
                          onSelectedWithCenter: (globalCenter) {
                            showColorSplashOverlay(
                              context,
                              globalCenter: globalCenter,
                              color: color,
                              maxRadius: activePalette.isGlitter ? 64.0 : 56.0,
                              isGlitter: activePalette.isGlitter,
                            );
                            viewModel.selectColor(
                              color,
                              isGlitter: activePalette.isGlitter,
                            );
                          },
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHorizontalMobileDock(BuildContext context) {
    final palettes = viewModel.palettes;
    final activePalette = viewModel.currentPalette;
    final selectedColor = viewModel.selectedColor;
    final isSelectedGlitter = viewModel.isSelectedGlitter;

    return Container(
      key: const Key('horizontal_palette_dock'),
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
                return _PaletteTabChip(
                  paletteIcon: palette.icon,
                  label: palette.name,
                  accentColor: palette.accentColor,
                  isSelected: isSelected,
                  onTap: () => viewModel.selectPalette(index),
                );
              },
            ),
          ),

          const SizedBox(height: 10),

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
                          color.toARGB32() == selectedColor.toARGB32() &&
                              activePalette.isGlitter == isSelectedGlitter;
                      return _ColorSwatchButton(
                        color: color,
                        isGlitter: activePalette.isGlitter,
                        isSelected: isSelected,
                        onSelectedWithCenter: (globalCenter) {
                          showColorSplashOverlay(
                            context,
                            globalCenter: globalCenter,
                            color: color,
                            maxRadius: activePalette.isGlitter ? 64.0 : 56.0,
                            isGlitter: activePalette.isGlitter,
                          );
                          viewModel.selectColor(
                            color,
                            isGlitter: activePalette.isGlitter,
                          );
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
  }
}

class _PaletteTabChip extends StatelessWidget {
  const _PaletteTabChip({
    required this.paletteIcon,
    required this.label,
    required this.accentColor,
    required this.isSelected,
    required this.onTap,
  });

  final IconData paletteIcon;
  final String label;
  final Color accentColor;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 7),
        decoration: BoxDecoration(
          color: isSelected ? accentColor : const Color(0xFFF6F3EB),
          borderRadius: BorderRadius.circular(18),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              paletteIcon,
              size: 15,
              color: isSelected ? Colors.white : accentColor,
            ),
            const SizedBox(width: 5),
            Text(
              label,
              style: TextStyle(
                fontSize: 12.5,
                fontWeight: FontWeight.w800,
                color: isSelected ? Colors.white : const Color(0xFF3E4155),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SpinnerMixerLauncher extends StatelessWidget {
  const _SpinnerMixerLauncher({
    required this.selectedColor,
    required this.onTap,
    this.expanded = false,
  });

  final Color selectedColor;
  final VoidCallback onTap;
  final bool expanded;

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: 'Spin Color Mixer',
      child: GestureDetector(
        key: const Key('spinner_mixer_launcher'),
        onTap: onTap,
        child: Container(
          height: 50,
          padding: const EdgeInsets.symmetric(horizontal: 14),
          decoration: BoxDecoration(
            color: const Color(0xFFFFF5DA),
            borderRadius: BorderRadius.circular(25),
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
            mainAxisSize: expanded ? MainAxisSize.max : MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SizedBox(
                width: 32,
                height: 32,
                child: CustomPaint(
                  painter: _MiniWheelPainter(centerColor: selectedColor),
                ),
              ),
              const SizedBox(width: 8),
              Flexible(
                child: Text(
                  expanded ? 'Color Mixer' : 'Mix',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w900,
                    color: Color(0xFF232533),
                  ),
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
    this.isGlitter = false,
  });

  final Color color;
  final bool isSelected;
  final bool isGlitter;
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
                    ? color.withValues(alpha: 0.48)
                    : const Color(0x18232533),
                blurRadius: isSelected ? 11 : 4,
                offset: const Offset(0, 3),
              ),
            ],
          ),
          child: ClipOval(
            child: Stack(
              fit: StackFit.expand,
              children: [
                if (isGlitter)
                  CustomPaint(
                    painter: GlitterSwatchOverlayPainter(baseColor: color),
                  ),
                if (isSelected)
                  Center(
                    child: Icon(
                      isGlitter ? Icons.auto_awesome_rounded : Icons.check_rounded,
                      color: checkColor,
                      size: 24,
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
