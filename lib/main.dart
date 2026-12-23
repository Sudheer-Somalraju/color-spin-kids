import 'package:material_ui/material_ui.dart';

import 'data/repositories/artwork_repository.dart';
import 'data/repositories/gallery_repository.dart';
import 'ui/core/app_theme.dart';
import 'ui/features/home/views/object_picker_screen.dart';
import 'ui/features/studio/view_models/studio_view_model.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const ColorSpinKidsApp());
}

class ColorSpinKidsApp extends StatefulWidget {
  const ColorSpinKidsApp({
    super.key,
    this.artworkRepository,
    this.galleryRepository,
  });

  final ArtworkRepository? artworkRepository;
  final GalleryRepository? galleryRepository;

  @override
  State<ColorSpinKidsApp> createState() => _ColorSpinKidsAppState();
}

class _ColorSpinKidsAppState extends State<ColorSpinKidsApp> {
  late final ArtworkRepository _artworkRepository;
  late final GalleryRepository _galleryRepository;
  late final StudioViewModel _studioViewModel;

  @override
  void initState() {
    super.initState();
    _artworkRepository = widget.artworkRepository ?? ArtworkRepository();
    _galleryRepository = widget.galleryRepository ?? GalleryRepository();
    _studioViewModel = StudioViewModel(artworkRepository: _artworkRepository);
  }

  @override
  void dispose() {
    _studioViewModel.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ColorSpin Kids',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.buildTheme(),
      home: ObjectPickerScreen(
        viewModel: _studioViewModel,
        galleryRepository: _galleryRepository,
      ),
    );
  }
}
