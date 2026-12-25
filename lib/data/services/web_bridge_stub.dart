import 'dart:io';
import 'dart:typed_data';

void playWebFushSound() {}

bool downloadPngOnWeb(Uint8List pngBytes, String fileName) => false;

Future<(String, Uint8List)?> pickSketchOnWeb() async => null;

Future<Uint8List?> readLocalFileBytes(String path) async {
  if (path.isEmpty) return null;
  final file = File(path);
  if (!await file.exists()) return null;
  return file.readAsBytes();
}
