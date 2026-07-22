import 'package:image_picker/image_picker.dart';
import 'package:cloudinary_public/cloudinary_public.dart';
import 'package:flutter/foundation.dart';
import '../constants/app_config.dart';

class CloudinaryService {
  final CloudinaryPublic cloudinary = CloudinaryPublic(
    AppConfig.cloudinaryCloudName,
    AppConfig.cloudinaryUploadPreset,
    cache: false,
  );

  Future<String?> uploadImage(XFile imageFile, {String? folder}) async {
    try {
      final bytes = await imageFile.readAsBytes();
      final CloudinaryResponse response = await cloudinary.uploadFile(
        CloudinaryFile.fromBytesData(
          bytes,
          identifier: imageFile.name,
          folder: folder,
          resourceType: CloudinaryResourceType.Image,
        ),
      );
      return response.secureUrl;
    } catch (e) {
      return null;
    }
  }

  Future<String?> uploadPoster(XFile posterFile, {String? folder = 'posters'}) async {
    // Alias for uploadImage, just for organizational purposes
    return uploadImage(posterFile, folder: folder);
  }

  Future<String?> uploadVoiceNote(XFile voiceFile, {String? folder}) async {
    try {
      final bytes = await voiceFile.readAsBytes();
      final CloudinaryResponse response = await cloudinary.uploadFile(
        CloudinaryFile.fromBytesData(
          bytes,
          identifier: voiceFile.name.isEmpty ? 'voice_${DateTime.now().millisecondsSinceEpoch}.${kIsWeb ? 'webm' : 'm4a'}' : voiceFile.name,
          folder: folder,
          resourceType: CloudinaryResourceType.Video, // Cloudinary uses Video for Audio files
        ),
      );
      return response.secureUrl;
    } catch (e) {
      return null;
    }
  }

  Future<String?> uploadVideo(XFile videoFile, {String? folder}) async {
    try {
      final bytes = await videoFile.readAsBytes();
      final CloudinaryResponse response = await cloudinary.uploadFile(
        CloudinaryFile.fromBytesData(
          bytes,
          identifier: videoFile.name,
          folder: folder,
          resourceType: CloudinaryResourceType.Video,
        ),
      );
      return response.secureUrl;
    } catch (e) {
      return null;
    }
  }
}
