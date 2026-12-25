import 'dart:io';
import 'dart:typed_data';

import 'package:material_ui/material_ui.dart';

/// Displays an artwork/sketch image from memory bytes or a local file path on IO platforms.
class PlatformImage extends StatelessWidget {
  const PlatformImage({
    super.key,
    required this.path,
    this.bytes,
    this.fit = BoxFit.cover,
    this.width,
  });

  final String path;
  final Uint8List? bytes;
  final BoxFit fit;
  final double? width;

  @override
  Widget build(BuildContext context) {
    if (bytes != null) {
      return Image.memory(
        bytes!,
        fit: fit,
        width: width,
        errorBuilder: (_, _, _) => const Center(
          child: Icon(Icons.draw_rounded, size: 42),
        ),
      );
    }
    return Image.file(
      File(path),
      fit: fit,
      width: width,
      errorBuilder: (_, _, _) => const Center(
        child: Icon(Icons.draw_rounded, size: 42),
      ),
    );
  }
}
