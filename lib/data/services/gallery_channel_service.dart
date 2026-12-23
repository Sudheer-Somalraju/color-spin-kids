import 'package:flutter/services.dart';

/// Saved artwork file info returned from native Android storage.
class SavedArtworkItem {
  const SavedArtworkItem({
    required this.path,
    required this.title,
    required this.timestampMs,
  });

  final String path;
  final String title;
  final int timestampMs;
}

/// Platform channel wrapper for saving PNG artworks to Android Photos/Gallery
/// and listing locally saved artworks without external plugins.
class GalleryChannelService {
  GalleryChannelService({MethodChannel? channel})
      : _channel = channel ?? const MethodChannel('com.colorspin/gallery');

  final MethodChannel _channel;

  Future<String?> saveArtworkPng({
    required Uint8List pngBytes,
    required String title,
  }) async {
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
    try {
      final deleted = await _channel.invokeMethod<bool>('deleteArtwork', {
        'path': path,
      });
      return deleted ?? false;
    } on MissingPluginException {
      return false;
    }
  }
}
