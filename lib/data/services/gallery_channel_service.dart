import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

import '../../domain/models/user_sketch.dart';
import 'web_bridge.dart';

/// Saved artwork file info returned from native Android storage or Web memory.
class SavedArtworkItem {
  const SavedArtworkItem({
    required this.path,
    required this.title,
    required this.timestampMs,
    this.imageBytes,
  });

  final String path;
  final String title;
  final int timestampMs;
  final Uint8List? imageBytes;
}

/// Platform service for saving PNG artworks and picking/managing user sketches
/// across both Android (MethodChannel) and Web (browser file picker & download).
class GalleryChannelService {
  GalleryChannelService({MethodChannel? channel})
      : _channel = channel ?? const MethodChannel('com.colorspin/gallery');

  final MethodChannel _channel;

  // In-memory gallery & sketches for browser sessions on Web
  final List<SavedArtworkItem> _webArtworks = [];
  final List<UserSketch> _webSketches = [];

  Future<String?> saveArtworkPng({
    required Uint8List pngBytes,
    required String title,
  }) async {
    if (kIsWeb) {
      final ts = DateTime.now().millisecondsSinceEpoch;
      final safe = title.replaceAll(RegExp(r'[^A-Za-z0-9_ -]'), '').trim();
      final fileName = '${(safe.isEmpty ? 'ColorSpinKids' : safe).replaceAll(' ', '_')}_$ts.png';
      downloadPngOnWeb(pngBytes, fileName);
      final id = 'web_art_$ts';
      _webArtworks.insert(
        0,
        SavedArtworkItem(
          path: id,
          title: title,
          timestampMs: ts,
          imageBytes: pngBytes,
        ),
      );
      return id;
    }

    try {
      final result = await _channel.invokeMethod<String>('saveArtwork', {
        'bytes': pngBytes,
        'title': title,
      });
      return result;
    } on MissingPluginException {
      return null;
    }
  }

  Future<List<SavedArtworkItem>> listSavedArtworks() async {
    if (kIsWeb) {
      return List.unmodifiable(_webArtworks);
    }
    try {
      final rawList = await _channel.invokeMethod<List<Object?>>('listArtworks');
      if (rawList == null) return const [];
      return rawList
          .whereType<Map<Object?, Object?>>()
          .map(
            (m) => SavedArtworkItem(
              path: (m['path'] as String?) ?? '',
              title: (m['title'] as String?) ?? 'Artwork',
              timestampMs: (m['timestampMs'] as int?) ?? 0,
            ),
          )
          .where((item) => item.path.isNotEmpty)
          .toList();
    } on MissingPluginException {
      return const [];
    }
  }

  Future<bool> deleteArtwork(String path) async {
    if (kIsWeb) {
      final before = _webArtworks.length;
      _webArtworks.removeWhere((a) => a.path == path);
      return _webArtworks.length < before;
    }
    try {
      final deleted = await _channel.invokeMethod<bool>('deleteArtwork', {
        'path': path,
      });
      return deleted ?? false;
    } on MissingPluginException {
      return false;
    }
  }

  Future<UserSketch?> pickSketch() async {
    if (kIsWeb) {
      final picked = await pickSketchOnWeb();
      if (picked == null) return null;
      final ts = DateTime.now().millisecondsSinceEpoch;
      final sketch = UserSketch(
        id: 'web_sketch_$ts',
        path: 'web_sketch_$ts',
        title: picked.$1,
        timestampMs: ts,
        imageBytes: picked.$2,
      );
      _webSketches.insert(0, sketch);
      return sketch;
    }
    try {
      final raw = await _channel.invokeMethod<Map<Object?, Object?>>('pickSketch');
      if (raw == null) return null;
      final path = (raw['path'] as String?) ?? '';
      if (path.isEmpty) return null;
      return UserSketch(
        id: (raw['id'] as String?) ?? 'sketch_${DateTime.now().millisecondsSinceEpoch}',
        path: path,
        title: (raw['title'] as String?) ?? 'My Sketch',
        timestampMs: (raw['timestampMs'] as int?) ?? 0,
      );
    } on MissingPluginException {
      return null;
    }
  }

  Future<List<UserSketch>> listSketches() async {
    if (kIsWeb) {
      return List.unmodifiable(_webSketches);
    }
    try {
      final rawList = await _channel.invokeMethod<List<Object?>>('listSketches');
      if (rawList == null) return const [];
      return rawList
          .whereType<Map<Object?, Object?>>()
          .map(
            (m) => UserSketch(
              id: (m['id'] as String?) ?? '',
              path: (m['path'] as String?) ?? '',
              title: (m['title'] as String?) ?? 'My Sketch',
              timestampMs: (m['timestampMs'] as int?) ?? 0,
            ),
          )
          .where((s) => s.path.isNotEmpty)
          .toList();
    } on MissingPluginException {
      return const [];
    }
  }

  Future<bool> deleteSketch(String path) async {
    if (kIsWeb) {
      final before = _webSketches.length;
      _webSketches.removeWhere((s) => s.path == path);
      return _webSketches.length < before;
    }
    try {
      final deleted = await _channel.invokeMethod<bool>('deleteSketch', {
        'path': path,
      });
      return deleted ?? false;
    } on MissingPluginException {
      return false;
    }
  }
}
