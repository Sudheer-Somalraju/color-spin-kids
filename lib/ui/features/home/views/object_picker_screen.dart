import 'package:material_ui/material_ui.dart';

import '../../../../data/repositories/artwork_repository.dart';
import '../../../../data/repositories/gallery_repository.dart';
import '../../../../domain/models/brush_stroke.dart';
import '../../../../domain/models/coloring_object.dart';
import '../../../../domain/models/user_sketch.dart';
import '../../../core/platform_image.dart';
import '../../gallery/views/gallery_screen.dart';
import '../../studio/view_models/studio_view_model.dart';
import '../../studio/views/studio_screen.dart';
import '../../studio/views/widgets/coloring_canvas.dart';

/// Cheerful home screen with 60+ categorized coloring styles and Upload Sketch support.
class ObjectPickerScreen extends StatefulWidget {
  const ObjectPickerScreen({
    super.key,
    required this.viewModel,
    required this.galleryRepository,
  });

  final StudioViewModel viewModel;
  final GalleryRepository galleryRepository;

  @override
  State<ObjectPickerScreen> createState() => _ObjectPickerScreenState();
}

class _ObjectPickerScreenState extends State<ObjectPickerScreen> {
  String _selectedCategory = 'All';
  List<UserSketch> _uploadedSketches = const [];
  bool _isUploading = false;

  @override
  void initState() {
    super.initState();
    _loadSketches();
  }

  Future<void> _loadSketches() async {
    final sketches = await widget.galleryRepository.getUploadedSketches();
    if (!mounted) return;
    setState(() => _uploadedSketches = sketches);
  }

  void _openVectorStudio(ColoringObject object) {
    widget.viewModel.selectObject(object);
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => StudioScreen(
          viewModel: widget.viewModel,
          galleryRepository: widget.galleryRepository,
        ),
      ),
    );
  }

  void _openSketchStudio(UserSketch sketch) {
    widget.viewModel.openSketch(sketch);
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => StudioScreen(
          viewModel: widget.viewModel,
          galleryRepository: widget.galleryRepository,
        ),
      ),
    );
  }

  Future<void> _uploadSketch() async {
    if (_isUploading) return;
    setState(() => _isUploading = true);
    try {
      final imported = await widget.galleryRepository.pickSketch();
      if (!mounted) return;
      if (imported != null) {
        await _loadSketches();
        if (!mounted) return;
        _openSketchStudio(imported);
      }
    } finally {
      if (mounted) {
        setState(() => _isUploading = false);
      }
    }
  }

  Future<void> _deleteSketch(UserSketch sketch) async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(26)),
        backgroundColor: const Color(0xFFFFFBF2),
        title: const Text('Remove Sketch?'),
        content: Text('Remove "${sketch.title}" from My Sketches?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('Keep It'),
          ),
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: const Color(0xFFFF5A5F),
            ),
            onPressed: () => Navigator.of(context).pop(true),
            child: const Text('Remove'),
          ),
        ],
      ),
    );
    if (confirm == true) {
      await widget.galleryRepository.deleteSketch(sketch.path);
      await _loadSketches();
    }
  }

  void _openGallery() {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => GalleryScreen(
          galleryRepository: widget.galleryRepository,
        ),
      ),
    );
  }

  IconData _categoryIcon(String category) {
    return switch (category) {
      'All' => Icons.apps_rounded,
      'Animals' => Icons.pets_rounded,
      'Kids & Play' => Icons.toys_rounded,
      'Nature' => Icons.park_rounded,
      'Vehicles' => Icons.directions_boat_rounded,
      'Space & Magic' => Icons.auto_awesome_rounded,
      'Treats' => Icons.icecream_rounded,
      'Patterns' => Icons.filter_vintage_rounded,
      'My Sketches' => Icons.draw_rounded,
      _ => Icons.palette_rounded,
    };
  }

  Color _categoryColor(String category) {
    return switch (category) {
      'All' => const Color(0xFFFF5A5F),
      'Animals' => const Color(0xFF2ECC40),
      'Kids & Play' => const Color(0xFFFF8C00),
      'Nature' => const Color(0xFF2EB872),
      'Vehicles' => const Color(0xFF2E86FF),
      'Space & Magic' => const Color(0xFF8E24AA),
      'Treats' => const Color(0xFFFF4D94),
      'Patterns' => const Color(0xFF00A8E8),
      'My Sketches' => const Color(0xFFE76F51),
      _ => const Color(0xFFFF5A5F),
    };
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: widget.viewModel,
      builder: (context, _) {
        final allObjects = widget.viewModel.coloringObjects;
        final isMySketchesTab = _selectedCategory == 'My Sketches';
        final filteredObjects = isMySketchesTab
            ? const <ColoringObject>[]
            : _selectedCategory == 'All'
                ? allObjects
                : allObjects
                    .where((o) => o.category == _selectedCategory)
                    .toList();

        // Build unified grid items: Upload card + user sketches (on All or My Sketches) + vector objects
        final showUploadCard = _selectedCategory == 'All' || isMySketchesTab;
        final sketchesToShow =
            (_selectedCategory == 'All' || isMySketchesTab)
                ? _uploadedSketches
                : const <UserSketch>[];

        final totalCards = (showUploadCard ? 1 : 0) +
            sketchesToShow.length +
            filteredObjects.length;

        return Scaffold(
          body: SafeArea(
            child: CustomScrollView(
              slivers: [
                // Header
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(18, 14, 18, 10),
                    child: Row(
                      children: [
                        Container(
                          width: 46,
                          height: 46,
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
                              radius: 12,
                              backgroundColor: Colors.white,
                              child: Icon(
                                Icons.brush_rounded,
                                size: 15,
                                color: Color(0xFF232533),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                'ColorSpin Kids',
                                style: TextStyle(
                                  fontSize: 22,
                                  fontWeight: FontWeight.w900,
                                  color: Color(0xFF232533),
                                  letterSpacing: -0.4,
                                ),
                              ),
                              Text(
                                '${allObjects.length} pictures + your sketches!',
                                style: const TextStyle(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w700,
                                  color: Color(0xFF6B6E82),
                                ),
                              ),
                            ],
                          ),
                        ),
                        IconButton.filledTonal(
                          style: IconButton.styleFrom(
                            backgroundColor: const Color(0xFFE7F3FF),
                            foregroundColor: const Color(0xFF2E86FF),
                          ),
                          tooltip: 'Upload Sketch',
                          onPressed: _isUploading ? null : _uploadSketch,
                          icon: _isUploading
                              ? const SizedBox(
                                  width: 20,
                                  height: 20,
                                  child: CircularProgressIndicator(strokeWidth: 2),
                                )
                              : const Icon(Icons.add_photo_alternate_rounded),
                        ),
                        const SizedBox(width: 6),
                        FilledButton.tonalIcon(
                          style: FilledButton.styleFrom(
                            backgroundColor: const Color(0xFFFFF0C2),
                            foregroundColor: const Color(0xFF232533),
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 10,
                            ),
                          ),
                          onPressed: _openGallery,
                          icon: const Icon(Icons.photo_library_rounded, size: 19),
                          label: const Text(
                            'Gallery',
                            style: TextStyle(
                              fontWeight: FontWeight.w800,
                              fontSize: 13,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                // Horizontal Category Filter Pills
                SliverToBoxAdapter(
                  child: SizedBox(
                    height: 46,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      padding: const EdgeInsets.fromLTRB(16, 2, 16, 8),
                      itemCount: ArtworkRepository.categories.length,
                      separatorBuilder: (_, _) => const SizedBox(width: 8),
                      itemBuilder: (context, index) {
                        final cat = ArtworkRepository.categories[index];
                        final isSelected = _selectedCategory == cat;
                        final accent = _categoryColor(cat);
                        final count = cat == 'All'
                            ? allObjects.length + _uploadedSketches.length
                            : cat == 'My Sketches'
                                ? _uploadedSketches.length
                                : allObjects
                                    .where((o) => o.category == cat)
                                    .length;

                        return GestureDetector(
                          onTap: () => setState(() => _selectedCategory = cat),
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 180),
                            padding: const EdgeInsets.symmetric(horizontal: 12),
                            decoration: BoxDecoration(
                              color: isSelected ? accent : Colors.white,
                              borderRadius: BorderRadius.circular(18),
                              border: Border.all(
                                color: isSelected
                                    ? accent
                                    : const Color(0xFFE7DFCF),
                                width: 1.8,
                              ),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(
                                  _categoryIcon(cat),
                                  size: 16,
                                  color: isSelected ? Colors.white : accent,
                                ),
                                const SizedBox(width: 6),
                                Text(
                                  '$cat ($count)',
                                  style: TextStyle(
                                    fontSize: 13,
                                    fontWeight: FontWeight.w800,
                                    color: isSelected
                                        ? Colors.white
                                        : const Color(0xFF232533),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ),

                // Responsive Coloring Grid
                SliverPadding(
                  padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
                  sliver: SliverGrid(
                    gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                      maxCrossAxisExtent: 220,
                      mainAxisSpacing: 14,
                      crossAxisSpacing: 14,
                      childAspectRatio: 0.84,
                    ),
                    delegate: SliverChildBuilderDelegate(
                      (context, index) {
                        var cursor = index;

                        // 1. Upload Sketch CTA Card
                        if (showUploadCard) {
                          if (cursor == 0) {
                            return _UploadSketchCard(
                              isLoading: _isUploading,
                              onTap: _uploadSketch,
                            );
                          }
                          cursor -= 1;
                        }

                        // 2. Uploaded User Sketches
                        if (cursor < sketchesToShow.length) {
                          final sketch = sketchesToShow[cursor];
                          return _UploadedSketchCard(
                            sketch: sketch,
                            onTap: () => _openSketchStudio(sketch),
                            onDelete: () => _deleteSketch(sketch),
                          );
                        }
                        cursor -= sketchesToShow.length;

                        // 3. Built-in Vector Coloring Objects
                        final obj = filteredObjects[cursor];
                        final savedColors = widget.viewModel.savedColorsFor(obj.id);
                        final savedGlitter =
                            widget.viewModel.savedGlitterRegionsFor(obj.id);
                        final savedStrokes = widget.viewModel.savedStrokesFor(obj.id);
                        final hasProgress =
                            savedColors.isNotEmpty || savedStrokes.isNotEmpty;

                        return _ObjectCard(
                          object: obj,
                          displayColors:
                              hasProgress ? savedColors : obj.previewPalette,
                          displayGlitterRegions:
                              hasProgress ? savedGlitter : const {},
                          displayStrokes: savedStrokes,
                          hasProgress: hasProgress,
                          onTap: () => _openVectorStudio(obj),
                        );
                      },
                      childCount: totalCards,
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

class _UploadSketchCard extends StatelessWidget {
  const _UploadSketchCard({
    required this.isLoading,
    required this.onTap,
  });

  final bool isLoading;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: const Color(0xFFEAF4FF),
      borderRadius: BorderRadius.circular(26),
      child: InkWell(
        key: const Key('upload_sketch_card'),
        borderRadius: BorderRadius.circular(26),
        onTap: isLoading ? null : onTap,
        child: Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(26),
            border: Border.all(
              color: const Color(0xFF2E86FF),
              width: 2.5,
            ),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 68,
                height: 68,
                decoration: const BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                ),
                child: Center(
                  child: isLoading
                      ? const CircularProgressIndicator()
                      : const Icon(
                          Icons.add_photo_alternate_rounded,
                          size: 36,
                          color: Color(0xFF2E86FF),
                        ),
                ),
              ),
              const SizedBox(height: 12),
              const Text(
                'Upload Sketch',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w900,
                  color: Color(0xFF232533),
                ),
              ),
              const SizedBox(height: 4),
              const Text(
                'Pick your own drawing & paint it!',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 11.5,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF4A668C),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _UploadedSketchCard extends StatelessWidget {
  const _UploadedSketchCard({
    required this.sketch,
    required this.onTap,
    required this.onDelete,
  });

  final UserSketch sketch;
  final VoidCallback onTap;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: const Color(0xFFFFF3E6),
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
                        child: PlatformImage(
                          path: sketch.path,
                          bytes: sketch.imageBytes,
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    Positioned(
                      top: 6,
                      left: 6,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 7,
                          vertical: 3,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xFF2E86FF),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: const Text(
                          'My Sketch',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 10,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                      ),
                    ),
                    Positioned(
                      top: 2,
                      right: 2,
                      child: IconButton.filled(
                        style: IconButton.styleFrom(
                          backgroundColor: Colors.white.withValues(alpha: 0.9),
                          foregroundColor: const Color(0xFFFF5A5F),
                          minimumSize: const Size(28, 28),
                          padding: EdgeInsets.zero,
                        ),
                        icon: const Icon(Icons.close_rounded, size: 16),
                        onPressed: onDelete,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 8),
              Text(
                sketch.title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w900,
                  color: Color(0xFF232533),
                ),
              ),
              const Text(
                'Uploaded Sketch',
                style: TextStyle(
                  fontSize: 11.5,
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

class _ObjectCard extends StatelessWidget {
  const _ObjectCard({
    required this.object,
    required this.displayColors,
    required this.displayGlitterRegions,
    required this.displayStrokes,
    required this.hasProgress,
    required this.onTap,
  });

  final ColoringObject object;
  final Map<String, Color> displayColors;
  final Set<String> displayGlitterRegions;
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
                            glitterRegions: displayGlitterRegions,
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
                  fontSize: 15,
                  fontWeight: FontWeight.w900,
                  color: Color(0xFF232533),
                ),
              ),
              Text(
                object.category,
                style: const TextStyle(
                  fontSize: 11.5,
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
