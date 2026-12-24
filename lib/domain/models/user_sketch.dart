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

/// A user-uploaded sketch stored locally on the device.
class UserSketch {
  const UserSketch({
    required this.id,
    required this.path,
    required this.title,
    required this.timestampMs,
  });

  final String id;
  final String path;
  final String title;
  final int timestampMs;
}
