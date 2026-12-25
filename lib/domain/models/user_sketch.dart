import 'dart:typed_data';

/// Line extraction sensitivity presets for uploaded sketches.
enum SketchLineStrength {
  pencil('Pencil', 36),
  normal('Normal', 62),
  bold('Bold', 95);

  const SketchLineStrength(this.label, this.contrastDrop);

  final String label;

  /// Luminance drop below paper-white required to classify a pixel as a line.
  final int contrastDrop;
}

/// A user-uploaded sketch stored locally on Android or in memory on Web.
class UserSketch {
  const UserSketch({
    required this.id,
    required this.path,
    required this.title,
    required this.timestampMs,
    this.imageBytes,
  });

  final String id;
  final String path;
  final String title;
  final int timestampMs;

  /// Optional PNG bytes used on Flutter Web (and unit tests) without dart:io.
  final Uint8List? imageBytes;
}
