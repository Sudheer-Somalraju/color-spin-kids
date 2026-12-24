import 'dart:typed_data';

import '../../domain/models/user_sketch.dart';
import '../services/gallery_channel_service.dart';

/// Repository for saving finished kid paintings and managing uploaded sketches.
class GalleryRepository {
  GalleryRepository({GalleryChannelService? service})
      : _service = service ?? GalleryChannelService();

  final GalleryChannelService _service;

  Future<String?> saveArtwork({
    required Uint8List pngBytes,
    required String objectTitle,
  }) {
    return _service.saveArtworkPng(pngBytes: pngBytes, title: objectTitle);
  }

  Future<List<SavedArtworkItem>> getSavedArtworks() {
    return _service.listSavedArtworks();
  }

  Future<bool> deleteArtwork(String path) {
    return _service.deleteArtwork(path);
  }

  Future<UserSketch?> pickSketch() {
    return _service.pickSketch();
  }

  Future<List<UserSketch>> getUploadedSketches() {
    return _service.listSketches();
  }

  Future<bool> deleteSketch(String path) {
    return _service.deleteSketch(path);
  }
}
