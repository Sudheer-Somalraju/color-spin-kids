import 'package:material_ui/material_ui.dart';

import '../../../../../domain/models/painting_tool.dart';
import '../../../../../domain/models/user_sketch.dart';
import '../../view_models/studio_view_model.dart';

/// Chunky, kid-friendly toolbar for painting tools, brush sizes, sketch lines, and undo/redo.
class StudioToolBar extends StatelessWidget {
  const StudioToolBar({
    super.key,
    required this.viewModel,
    this.wrapLayout = false,
  });

  final StudioViewModel viewModel;
  final bool wrapLayout;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: viewModel,
      builder: (context, _) {
        final tool = viewModel.activeTool;
        final showBrushOptions =
            tool == PaintingTool.brush || tool == PaintingTool.eraser;
        final showSketchLineBar = viewModel.isSketchMode && !showBrushOptions;

        final toolButtons = <Widget>[
          _ToolPill(
            icon: Icons.format_color_fill_rounded,
            label: 'Fill',
            activeColor: const Color(0xFFFF5A5F),
            isSelected: tool == PaintingTool.bucket,
            onTap: () => viewModel.selectTool(PaintingTool.bucket),
          ),
          _ToolPill(
            icon: Icons.brush_rounded,
            label: 'Brush',
            activeColor: const Color(0xFF8E24AA),
            isSelected: tool == PaintingTool.brush,
            onTap: () => viewModel.selectTool(PaintingTool.brush),
          ),
          _ToolPill(
            icon: Icons.auto_fix_normal_rounded,
            label: 'Eraser',
            activeColor: const Color(0xFFFF8C00),
            isSelected: tool == PaintingTool.eraser,
            onTap: () => viewModel.selectTool(PaintingTool.eraser),
          ),
          _ToolPill(
            icon: Icons.pan_tool_rounded,
            label: 'Move',
            activeColor: const Color(0xFF2E86FF),
            isSelected: tool == PaintingTool.pan,
            onTap: () => viewModel.selectTool(PaintingTool.pan),
          ),
          _IconActionButton(
            icon: Icons.undo_rounded,
            tooltip: 'Undo',
            onTap: viewModel.canUndo ? viewModel.undo : null,
          ),
          _IconActionButton(
            icon: Icons.redo_rounded,
            tooltip: 'Redo',
            onTap: viewModel.canRedo ? viewModel.redo : null,
          ),
        ];

        return Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (wrapLayout)
              Wrap(
                spacing: 8,
                runSpacing: 8,
                alignment: WrapAlignment.center,
                children: toolButtons,
              )
            else
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: Row(
                  children: [
                    for (var i = 0; i < toolButtons.length; i++) ...[
                      toolButtons[i],
                      if (i < toolButtons.length - 1) const SizedBox(width: 8),
                    ],
                  ],
                ),
              ),

            // Brush size + Inside-Lines sub-strip
            AnimatedSize(
              duration: const Duration(milliseconds: 200),
              curve: Curves.easeOutCubic,
              child: showBrushOptions
                  ? Padding(
                      padding: const EdgeInsets.only(top: 8, left: 12, right: 12),
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(18),
                          border: Border.all(
                            color: const Color(0xFFEBE4D4),
                            width: 1.5,
                          ),
                        ),
                        child: Wrap(
                          alignment: WrapAlignment.center,
                          crossAxisAlignment: WrapCrossAlignment.center,
                          spacing: 6,
                          runSpacing: 6,
                          children: [
                            const Text(
                              'Size:',
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w800,
                                color: Color(0xFF56596D),
                              ),
                            ),
                            for (final size in BrushSize.values)
                              _BrushSizeDot(
                                size: size,
                                color: tool == PaintingTool.eraser
                                    ? const Color(0xFFFF8C00)
                                    : viewModel.selectedColor,
                                selected: viewModel.brushSize == size,
                                onTap: () => viewModel.selectBrushSize(size),
                              ),
                            if (tool == PaintingTool.brush &&
                                !viewModel.isSketchMode)
                              GestureDetector(
                                onTap: viewModel.toggleStayInLines,
                                child: AnimatedContainer(
                                  duration: const Duration(milliseconds: 180),
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 10,
                                    vertical: 5,
                                  ),
                                  decoration: BoxDecoration(
                                    color: viewModel.stayInLines
                                        ? const Color(0xFFE7F8EC)
                                        : const Color(0xFFF4F4F6),
                                    borderRadius: BorderRadius.circular(14),
                                    border: Border.all(
                                      color: viewModel.stayInLines
                                          ? const Color(0xFF2ECC40)
                                          : const Color(0xFFD5D7E0),
                                      width: 1.5,
                                    ),
                                  ),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Icon(
                                        viewModel.stayInLines
                                            ? Icons.lock_rounded
                                            : Icons.lock_open_rounded,
                                        size: 15,
                                        color: viewModel.stayInLines
                                            ? const Color(0xFF1F9D38)
                                            : const Color(0xFF6B6E82),
                                      ),
                                      const SizedBox(width: 4),
                                      Text(
                                        'Inside Lines',
                                        style: TextStyle(
                                          fontSize: 12,
                                          fontWeight: FontWeight.w800,
                                          color: viewModel.stayInLines
                                              ? const Color(0xFF1F9D38)
                                              : const Color(0xFF6B6E82),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                          ],
                        ),
                      ),
                    )
                  : showSketchLineBar
                      ? Padding(
                          padding:
                              const EdgeInsets.only(top: 8, left: 12, right: 12),
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 5,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(18),
                              border: Border.all(
                                color: const Color(0xFFEBE4D4),
                                width: 1.5,
                              ),
                            ),
                            child: Wrap(
                              alignment: WrapAlignment.center,
                              crossAxisAlignment: WrapCrossAlignment.center,
                              spacing: 6,
                              runSpacing: 6,
                              children: [
                                const Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Icon(
                                      Icons.contrast_rounded,
                                      size: 16,
                                      color: Color(0xFF56596D),
                                    ),
                                    SizedBox(width: 5),
                                    Text(
                                      'Lines:',
                                      style: TextStyle(
                                        fontSize: 12,
                                        fontWeight: FontWeight.w800,
                                        color: Color(0xFF56596D),
                                      ),
                                    ),
                                  ],
                                ),
                                for (final preset in SketchLineStrength.values)
                                  GestureDetector(
                                    onTap: () =>
                                        viewModel.setSketchLineStrength(preset),
                                    child: AnimatedContainer(
                                      duration:
                                          const Duration(milliseconds: 160),
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 10,
                                        vertical: 5,
                                      ),
                                      decoration: BoxDecoration(
                                        color: viewModel.sketchLineStrength ==
                                                preset
                                            ? const Color(0xFF2E86FF)
                                            : const Color(0xFFF3F1EA),
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                      child: Text(
                                        preset.label,
                                        style: TextStyle(
                                          fontSize: 12,
                                          fontWeight: FontWeight.w800,
                                          color: viewModel.sketchLineStrength ==
                                                  preset
                                              ? Colors.white
                                              : const Color(0xFF3E4155),
                                        ),
                                      ),
                                    ),
                                  ),
                              ],
                            ),
                          ),
                        )
                      : const SizedBox.shrink(),
            ),
          ],
        );
      },
    );
  }
}

class _ToolPill extends StatelessWidget {
  const _ToolPill({
    required this.icon,
    required this.label,
    required this.activeColor,
    required this.isSelected,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final Color activeColor;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        decoration: BoxDecoration(
          color: isSelected ? activeColor : Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isSelected ? activeColor : const Color(0xFFE7DFCF),
            width: 2,
          ),
          boxShadow: isSelected
              ? [
                  BoxShadow(
                    color: activeColor.withValues(alpha: 0.30),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ]
              : const [],
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              size: 20,
              color: isSelected ? Colors.white : const Color(0xFF232533),
            ),
            const SizedBox(width: 6),
            Text(
              label,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w800,
                color: isSelected ? Colors.white : const Color(0xFF232533),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _IconActionButton extends StatelessWidget {
  const _IconActionButton({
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
        color: enabled ? Colors.white : const Color(0xFFF4F1EA),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
          side: BorderSide(
            color: enabled ? const Color(0xFFE7DFCF) : const Color(0xFFECE7DC),
            width: 2,
          ),
        ),
        child: InkWell(
          borderRadius: BorderRadius.circular(18),
          onTap: onTap,
          child: SizedBox(
            width: 44,
            height: 44,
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

class _BrushSizeDot extends StatelessWidget {
  const _BrushSizeDot({
    required this.size,
    required this.color,
    required this.selected,
    required this.onTap,
  });

  final BrushSize size;
  final Color color;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final dotDiameter = switch (size) {
      BrushSize.small => 11.0,
      BrushSize.medium => 17.0,
      BrushSize.large => 24.0,
    };

    final displayColor =
        color.computeLuminance() > 0.9 ? const Color(0xFF232533) : color;

    return Tooltip(
      message: size.label,
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 160),
          width: 36,
          height: 36,
          decoration: BoxDecoration(
            color: selected ? const Color(0xFFFFF3C4) : const Color(0xFFF6F5F8),
            shape: BoxShape.circle,
            border: Border.all(
              color: selected ? const Color(0xFFFF8C00) : const Color(0xFFE1DFE8),
              width: selected ? 2.5 : 1.5,
            ),
          ),
          child: Center(
            child: Container(
              width: dotDiameter,
              height: dotDiameter,
              decoration: BoxDecoration(
                color: displayColor,
                shape: BoxShape.circle,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
