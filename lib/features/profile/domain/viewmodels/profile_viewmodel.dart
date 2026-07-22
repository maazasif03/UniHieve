import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import '../../../../core/utils/base_viewmodel.dart';
import '../../data/models/user_profile_model.dart';
import '../../data/repositories/profile_repository.dart';

class ProfileViewModel extends BaseViewModel {
  final ProfileRepository _repository;
  final ImagePicker _picker = ImagePicker();

  ProfileViewModel({ProfileRepository? repository})
      : _repository = repository ?? ProfileRepository();

  UserProfileModel? _profile;
  UserProfileModel? get profile => _profile;

  bool _isUploadingImage = false;
  bool get isUploadingImage => _isUploadingImage;

  bool _isChangingPassword = false;
  bool get isChangingPassword => _isChangingPassword;

  String? _successMessage;
  String? get successMessage => _successMessage;

  // ── Load profile ─────────────────────────────────────────────────────
  Future<void> loadProfile() async {
    setState(ViewState.busy);
    try {
      _profile = await _repository.fetchProfile();
      setState(ViewState.idle);
    } catch (e) {
      setError('Failed to load profile: $e');
    }
  }

  // ── Update name ───────────────────────────────────────────────────────
  Future<void> updateName(String name, BuildContext context) async {
    if (name.trim().isEmpty) {
      setError('Name cannot be empty');
      return;
    }
    setState(ViewState.busy);
    try {
      await _repository.updateName(name.trim());
      _profile = _profile?.copyWith(name: name.trim());
      _successMessage = 'Name updated successfully!';
      setState(ViewState.idle);
      _clearSuccess();
    } catch (e) {
      setError('Failed to update name: $e');
    }
  }

  // ── Pick & upload profile image ───────────────────────────────────────
  Future<void> pickAndUploadImage() async {
    try {
      final XFile? picked =
          await _picker.pickImage(source: ImageSource.gallery, imageQuality: 80);
      if (picked == null) return;

      _isUploadingImage = true;
      _successMessage = null;
      notifyListeners();

      final url = await _repository.uploadAndUpdateProfileImage(picked);
      if (url != null) {
        _profile = _profile?.copyWith(profileImage: url);
        _successMessage = 'Profile photo updated!';
      }

      _isUploadingImage = false;
      notifyListeners();
      _clearSuccess();
    } catch (e) {
      _isUploadingImage = false;
      setError('Failed to upload image: $e');
    }
  }

  // ── Change password ───────────────────────────────────────────────────
  Future<bool> changePassword(String newPassword) async {
    if (newPassword.length < 6) {
      setError('Password must be at least 6 characters');
      return false;
    }
    _isChangingPassword = true;
    _successMessage = null;
    notifyListeners();

    try {
      await _repository.changePassword(newPassword);
      _successMessage = 'Password changed successfully!';
      _isChangingPassword = false;
      notifyListeners();
      _clearSuccess();
      return true;
    } catch (e) {
      _isChangingPassword = false;
      setError('Failed to change password. Please re-login and try again.');
      return false;
    }
  }

  // ── Logout ────────────────────────────────────────────────────────────
  Future<void> logout(BuildContext context) async {
    setState(ViewState.busy);
    try {
      await _repository.signOut();
      if (context.mounted) {
        Navigator.of(context)
            .pushNamedAndRemoveUntil('/login', (route) => false);
      }
    } catch (e) {
      setError('Logout failed: $e');
    }
  }

  void clearError() => setError(null);

  void _clearSuccess() {
    Future.delayed(const Duration(seconds: 3), () {
      _successMessage = null;
      notifyListeners();
    });
  }
}
