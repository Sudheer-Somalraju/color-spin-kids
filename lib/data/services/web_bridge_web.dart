import 'dart:convert';
import 'dart:js_interop';
import 'dart:typed_data';

@JS('__colorSpinPlayFush')
external void _jsPlayFush();

@JS('__colorSpinDownloadPng')
external JSBoolean _jsDownloadPng(JSString base64Png, JSString fileName);

@JS('__colorSpinPickSketch')
external JSPromise<JSString> _jsPickSketch();

void playWebFushSound() {
  try {
    _jsPlayFush();
  } catch (_) {}
}

bool downloadPngOnWeb(Uint8List pngBytes, String fileName) {
  try {
    final b64 = base64Encode(pngBytes);
    return _jsDownloadPng(b64.toJS, fileName.toJS).toDart;
  } catch (_) {
    return false;
  }
}

Future<(String, Uint8List)?> pickSketchOnWeb() async {
  try {
    final jsResult = await _jsPickSketch().toDart;
    final raw = jsResult.toDart;
    if (raw.isEmpty) return null;
    final sep = raw.indexOf('|||');
    if (sep <= 0) return null;
    final title = raw.substring(0, sep);
    final b64 = raw.substring(sep + 3);
    if (b64.isEmpty) return null;
    return (title, base64Decode(b64));
  } catch (_) {
    return null;
  }
}

Future<Uint8List?> readLocalFileBytes(String path) async => null;
