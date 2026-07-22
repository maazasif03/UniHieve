import 'package:image_picker/image_picker.dart';
import '../../../../core/services/cloudinary_service.dart';
import '../models/user_profile_model.dart';
import '../services/profile_service.dart';

abstract class IProfileRepository {
  Future<UserProfileModel?> fetchProfile();
  Future<void> updateName(String name);
  Future<String?> uploadAndUpdateProfileImage(XFile image);
  Future<void> changePassword(String newPassword);
  Future<void> signOut();
}

class ProfileRepository implements IProfileRepository {
  final ProfileService _profileService;
  final CloudinaryService _cloudinaryService;

  ProfileRepository({
    ProfileService? profileService,
    CloudinaryService? cloudinaryService,
  })  : _profileService = profileService ?? ProfileService(),
        _cloudinaryService = cloudinaryService ?? CloudinaryService();

  @override
  Future<UserProfileModel?> fetchProfile() => _profileService.fetchProfile();

  @override
  Future<void> updateName(String name) => _profileService.updateName(name);

  @override
  Future<String?> uploadAndUpdateProfileImage(XFile image) async {
    final url = await _cloudinaryService.uploadImage(image, folder: 'profile_images');
    if (url != null) {
      await _profileService.updateProfileImage(url);
    }
    return url;
  }

  @override
  Future<void> changePassword(String newPassword) =>
      _profileService.changePassword(newPassword);

  @override
  Future<void> signOut() => _profileService.signOut();
}
