import 'dart:ui' as ui;

import 'package:flutter/rendering.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../data/repositories/gallery_repository.dart';
import '../view_models/studio_view_model.dart';
import 'widgets/coloring_canvas.dart';
import 'widgets/paint_splash_overlay.dart';
import 'widgets/palette_dock.dart';
import 'widgets/spinner_color_mixer_sheet.dart';
import 'widgets/tool_bar.dart';

/// Main painting studio screen with adaptive layout for phones and tablets.
class StudioScreen extends StatefulWidget {
  const StudioScreen({
    super.key,
    required this.viewModel,
    required this.galleryRepository,
  });

  final StudioViewModel viewModel;
  final GalleryRepository galleryRepository;

  @override
  State<StudioScreen> createState() => _StudioScreenState();
}

class _StudioScreenState extends State<StudioScreen> {
  final GlobalKey _exportBoundaryKey = GlobalKey();
  bool _isSaving = false;

  void _openSpinnerMixer() {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (sheetContext) => SpinnerColorMixerSheet(
        initialColor: widget.viewModel.selectedColor,
        initialGlitter: widget.viewModel.isSelectedGlitter,
        onColorPicked: (pickedColor, {bool isGlitter = false}) {
          widget.viewModel.applyMixedColor(pickedColor, isGlitter: isGlitter);
          if (!mounted) return;
          final size = MediaQuery.sizeOf(context);
          showColorSplashOverlay(
            context,
            globalCenter: Offset(size.width * 0.32, size.height - 64),
            color: pickedColor,
            maxRadius: isGlitter ? 74.0 : 68.0,
            isGlitter: isGlitter,
          );
        },
      ),
    );
  }

  Future<void> _confirmClearCanvas() async {
    if (!widget.viewModel.hasAnyEdits) return;

    final shouldClear = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
        backgroundColor: const Color(0xFFFFFBF2),
        title: const Row(
          children: [
            Icon(Icons.refresh_rounded, color: Color(0xFFFF5A5F), size: 28),
            SizedBox(width: 8),
            Text('Start Fresh?'),
          ],
        ),
        content: const Text(
          'This will wipe all colors on this picture so you can paint it again!',
          style: TextStyle(fontSize: 15),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('Keep Painting'),
          ),
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: const Color(0xFFFF5A5F),
            ),
            onPressed: () => Navigator.of(context).pop(true),
            child: const Text('Clear All'),
          ),
        ],
      ),
    );

    if (shouldClear == true) {
      widget.viewModel.clearCurrentObject();
    }
  }

  Future<void> _saveMasterpiece() async {
    if (_isSaving) return;
    setState(() => _isSaving = true);

    try {
      final boundary = _exportBoundaryKey.currentContext?.findRenderObject()
          as RenderRepaintBoundary?;
      if (boundary == null) {
        _showBanner('Could not capture painting yet — try again!', isError: true);
        return;
      }

      final image = await boundary.toImage(pixelRatio: 3.0);
      final byteData = await image.toByteData(format: ui.ImageByteFormat.png);
      image.dispose();

      if (byteData == null) {
        _showBanner('Oops! Could not save image.', isError: true);
        return;
      }

      final savedPath = await widget.galleryRepository.saveArtwork(
        pngBytes: byteData.buffer.asUint8List(),
        objectTitle: widget.viewModel.activeTitle,
      );

      if (!mounted) return;
      if (savedPath != null) {
        _showBanner('Yay! Saved to Photos & My Gallery!');
      } else {
        _showBanner('Artwork ready! (Gallery save runs on Android)');
      }
    } finally {
      if (mounted) {
        setState(() => _isSaving = false);
      }
    }
  }

  void _showBanner(String message, {bool isError = false}) {
    if (!mounted) return;
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          behavior: SnackBarBehavior.floating,
          backgroundColor:
              isError ? const Color(0xFFFF5A5F) : const Color(0xFF2ECC40),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
          content: Row(
            children: [
              Icon(
                isError ? Icons.error_outline_rounded : Icons.star_rounded,
                color: Colors.white,
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  message,
                  style: const TextStyle(
                    fontWeight: FontWeight.w800,
                    fontSize: 14,
                    color: Colors.white,
                  ),
                ),
              ),
            ],
          ),
        ),
      );
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: widget.viewModel,
      builder: (context, _) {
        return Scaffold(
          appBar: AppBar(
            leading: IconButton(
              icon: const Icon(Icons.grid_view_rounded, size: 26),
              tooltip: 'Pick Picture',
              onPressed: () => Navigator.of(context).pop(),
            ),
            title: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 22,
                  height: 22,
                  decoration: BoxDecoration(
                    color: widget.viewModel.selectedColor,
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: const Color(0xFF232533),
                      width: 2,
                    ),
                  ),
                  child: widget.viewModel.isSelectedGlitter
                      ? Icon(
                          Icons.auto_awesome_rounded,
                          size: 13,
                          color: widget.viewModel.selectedColor
                                      .computeLuminance() >
                                  0.62
                              ? const Color(0xFF232533)
                              : Colors.white,
                        )
                      : null,
                ),
                const SizedBox(width: 8),
                Flexible(
                  child: Text(
                    widget.viewModel.activeTitle,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
            actions: [
              IconButton(
                onPressed: widget.viewModel.toggleSoundMuted,
                icon: Icon(
                  widget.viewModel.isSoundMuted
                      ? Icons.volume_off_rounded
                      : Icons.volume_up_rounded,
                  size: 24,
                ),
                tooltip: widget.viewModel.isSoundMuted
                    ? 'Turn Sound On'
                    : 'Mute Sound',
              ),
              IconButton(
                onPressed:
                    widget.viewModel.hasAnyEdits ? _confirmClearCanvas : null,
                icon: const Icon(Icons.delete_outline_rounded, size: 25),
                tooltip: 'Start Fresh',
              ),
              Padding(
                padding: const EdgeInsets.only(right: 10),
                child: FilledButton.icon(
                  style: FilledButton.styleFrom(
                    backgroundColor: const Color(0xFF2ECC40),
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 8,
                    ),
                  ),
                  onPressed: _isSaving ? null : _saveMasterpiece,
                  icon: _isSaving
                      ? const SizedBox(
                          width: 16,
                          height: 16,
                          child: CircularProgressIndicator(
                            strokeWidth: 2.5,
                            color: Colors.white,
                          ),
                        )
                      : const Icon(Icons.download_rounded, size: 20),
                  label: const Text('Save'),
                ),
              ),
            ],
          ),
          body: SafeArea(
            top: false,
            child: LayoutBuilder(
              builder: (context, constraints) {
                final isWide = constraints.maxWidth > 680;
                if (isWide) {
                  // Laptop / desktop / wide tablet layout with vertical paint board
                  return Row(
                    children: [
                      Expanded(
                        child: Padding(
                          padding: const EdgeInsets.fromLTRB(14, 4, 10, 14),
                          child: ColoringCanvas(
                            viewModel: widget.viewModel,
                            exportBoundaryKey: _exportBoundaryKey,
                          ),
                        ),
                      ),
                      SizedBox(
                        width: 336,
                        child: Padding(
                          padding: const EdgeInsets.fromLTRB(4, 4, 14, 14),
                          child: Column(
                            children: [
                              StudioToolBar(
                                viewModel: widget.viewModel,
                                wrapLayout: true,
                              ),
                              const SizedBox(height: 12),
                              Expanded(
                                child: PaletteDock(
                                  viewModel: widget.viewModel,
                                  onOpenSpinnerMixer: _openSpinnerMixer,
                                  verticalLayout: true,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  );
                }

                // Portrait mobile phone layout (compact horizontal bottom dock)
                return Column(
                  children: [
                    StudioToolBar(viewModel: widget.viewModel),
                    const SizedBox(height: 8),
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 12),
                        child: ColoringCanvas(
                          viewModel: widget.viewModel,
                          exportBoundaryKey: _exportBoundaryKey,
                        ),
                      ),
                    ),
                    const SizedBox(height: 8),
                    PaletteDock(
                      viewModel: widget.viewModel,
                      onOpenSpinnerMixer: _openSpinnerMixer,
                    ),
                  ],
                );
              },
            ),
          ),
        );
      },
    );
  }
}
