import 'package:image_picker/image_picker.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../../../../core/services/cloudinary_service.dart';
import '../models/media_metadata.dart';

abstract class IMediaRepository {
  /// Uploads an image (Chat) and returns metadata
  Future<MediaMetadata?> uploadImage(XFile file, {String? folder = 'chat_images'});

  /// Uploads a community poster and returns metadata
  Future<MediaMetadata?> uploadPoster(XFile file, {String? folder = 'posters'});

  /// Uploads a voice note and returns metadata
  Future<MediaMetadata?> uploadVoiceNote(XFile file, {String? folder});

  /// Uploads a video (Future support) and returns metadata
  Future<MediaMetadata?> uploadVideo(XFile file, {String? folder});
}

class MediaRepository implements IMediaRepository {
  final CloudinaryService _cloudinaryService;
  final FirebaseAuth _firebaseAuth;

  MediaRepository({
    required CloudinaryService cloudinaryService,
  })  : _cloudinaryService = cloudinaryService,
        _firebaseAuth = FirebaseAuth.instance;

  @override
  Future<MediaMetadata?> uploadImage(XFile file, {String? folder = 'chat_images'}) async {
    final url = await _cloudinaryService.uploadImage(file, folder: folder);
    if (url == null) return null;
    return MediaMetadata(
      url: url,
      type: MediaType.image,
      fileName: file.name,
      uploadedBy: _firebaseAuth.currentUser?.uid,
      timestamp: DateTime.now(),
    );
  }

  @override
  Future<MediaMetadata?> uploadPoster(XFile file, {String? folder = 'posters'}) async {
    final url = await _cloudinaryService.uploadPoster(file, folder: folder);
    if (url == null) return null;
    return MediaMetadata(
      url: url,
      type: MediaType.image,
      fileName: file.name,
      uploadedBy: _firebaseAuth.currentUser?.uid,
      timestamp: DateTime.now(),
    );
  }

  @override
  Future<MediaMetadata?> uploadVoiceNote(XFile file, {String? folder}) async {
    final url = await _cloudinaryService.uploadVoiceNote(file, folder: folder);
    if (url == null) return null;
    return MediaMetadata(
      url: url,
      type: MediaType.voice,
      fileName: file.name,
      uploadedBy: _firebaseAuth.currentUser?.uid,
      timestamp: DateTime.now(),
    );
  }

  @override
  Future<MediaMetadata?> uploadVideo(XFile file, {String? folder}) async {
    final url = await _cloudinaryService.uploadVideo(file, folder: folder);
    if (url == null) return null;
    return MediaMetadata(
      url: url,
      type: MediaType.video,
      fileName: file.name,
      uploadedBy: _firebaseAuth.currentUser?.uid,
      timestamp: DateTime.now(),
    );
  }
}
