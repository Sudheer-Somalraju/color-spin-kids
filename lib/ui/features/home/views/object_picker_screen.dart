import 'package:material_ui/material_ui.dart';

import '../../../../data/repositories/gallery_repository.dart';
import '../../../../domain/models/brush_stroke.dart';
import '../../../../domain/models/coloring_object.dart';
import '../../gallery/views/gallery_screen.dart';
import '../../studio/view_models/studio_view_model.dart';
import '../../studio/views/studio_screen.dart';
import '../../studio/views/widgets/coloring_canvas.dart';

/// Cheerful home screen where kids pick an object to paint or view saved art.
class ObjectPickerScreen extends StatelessWidget {
  const ObjectPickerScreen({
    super.key,
    required this.viewModel,
    required this.galleryRepository,
  });

  final StudioViewModel viewModel;
  final GalleryRepository galleryRepository;

  void _openStudio(BuildContext context, ColoringObject object) {
    viewModel.selectObject(object);
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => StudioScreen(
          viewModel: viewModel,
          galleryRepository: galleryRepository,
        ),
      ),
    );
  }

  void _openGallery(BuildContext context) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => GalleryScreen(galleryRepository: galleryRepository),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: viewModel,
      builder: (context, _) {
        final objects = viewModel.coloringObjects;

        return Scaffold(
          body: SafeArea(
            child: CustomScrollView(
              slivers: [
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(20, 18, 20, 12),
                    child: Row(
                      children: [
                        Container(
                          width: 48,
                          height: 48,
                          decoration: BoxDecoration(
                            gradient: const SweepGradient(
                              colors: [
                                Color(0xFFFF3B30),
                                Color(0xFFFFD60A),
                                Color(0xFF2ECC40),
                                Color(0xFF2E86FF),
                                Color(0xFFAF52DE),
                                Color(0xFFFF3B30),
                              ],
                            ),
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: const Color(0xFF232533),
                              width: 2.5,
                            ),
                          ),
                          child: const Center(
                            child: CircleAvatar(
                              radius: 13,
                              backgroundColor: Colors.white,
                              child: Icon(
                                Icons.brush_rounded,
                                size: 16,
                                color: Color(0xFF232533),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        const Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'ColorSpin Kids',
                                style: TextStyle(
                                  fontSize: 24,
                                  fontWeight: FontWeight.w900,
                                  color: Color(0xFF232533),
                                  letterSpacing: -0.4,
                                ),
                              ),
                              Text(
                                'Pick a picture to paint!',
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w700,
                                  color: Color(0xFF6B6E82),
                                ),
                              ),
                            ],
                          ),
                        ),
                        FilledButton.tonalIcon(
                          style: FilledButton.styleFrom(
                            backgroundColor: const Color(0xFFFFF0C2),
                            foregroundColor: const Color(0xFF232533),
                            padding: const EdgeInsets.symmetric(
                              horizontal: 14,
                              vertical: 10,
                            ),
                          ),
                          onPressed: () => _openGallery(context),
                          icon: const Icon(Icons.photo_library_rounded, size: 20),
                          label: const Text(
                            'Gallery',
                            style: TextStyle(fontWeight: FontWeight.w800),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                // Responsive coloring book grid
                SliverPadding(
                  padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
                  sliver: SliverGrid(
                    gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                      maxCrossAxisExtent: 230,
                      mainAxisSpacing: 14,
                      crossAxisSpacing: 14,
                      childAspectRatio: 0.84,
                    ),
                    delegate: SliverChildBuilderDelegate(
                      (context, index) {
                        final obj = objects[index];
                        final savedColors = viewModel.savedColorsFor(obj.id);
                        final savedStrokes = viewModel.savedStrokesFor(obj.id);
                        final hasProgress =
                            savedColors.isNotEmpty || savedStrokes.isNotEmpty;

                        return _ObjectCard(
                          object: obj,
                          displayColors:
                              hasProgress ? savedColors : obj.previewPalette,
                          displayStrokes: savedStrokes,
                          hasProgress: hasProgress,
                          onTap: () => _openStudio(context, obj),
                        );
                      },
                      childCount: objects.length,
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _ObjectCard extends StatelessWidget {
  const _ObjectCard({
    required this.object,
    required this.displayColors,
    required this.displayStrokes,
    required this.hasProgress,
    required this.onTap,
  });

  final ColoringObject object;
  final Map<String, Color> displayColors;
  final List<BrushStroke> displayStrokes;
  final bool hasProgress;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: object.cardColor,
      borderRadius: BorderRadius.circular(26),
      child: InkWell(
        borderRadius: BorderRadius.circular(26),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(26),
            border: Border.all(
              color: const Color(0xFFE7DFCF),
              width: 2,
            ),
          ),
          child: Column(
            children: [
              Expanded(
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(18),
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(18),
                        child: CustomPaint(
                          painter: ColoringArtworkPainter(
                            object: object,
                            regionColors: displayColors,
                            strokes: displayStrokes,
                            outlineScale: 1.25,
                          ),
                        ),
                      ),
                    ),
                    if (hasProgress)
                      Positioned(
                        top: 6,
                        right: 6,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: const Color(0xFF2ECC40),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Text(
                            'My Art',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 10,
                              fontWeight: FontWeight.w900,
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
              const SizedBox(height: 8),
              Text(
                object.title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w900,
                  color: Color(0xFF232533),
                ),
              ),
              Text(
                object.category,
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF6B6E82),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
