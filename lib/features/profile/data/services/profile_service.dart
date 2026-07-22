import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../models/user_profile_model.dart';

class ProfileService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  String? get currentUid => _auth.currentUser?.uid;

  // ── Fetch user profile + university name ───────────────────────────────
  Future<UserProfileModel?> fetchProfile() async {
    final uid = currentUid;
    if (uid == null) return null;

    final doc = await _firestore.collection('users').doc(uid).get();
    if (!doc.exists) return null;

    final data = doc.data()!;
    final universityId = data['universityId'] as String? ?? '';

    String universityName = '';
    if (universityId.isNotEmpty) {
      final uniDoc =
          await _firestore.collection('universities').doc(universityId).get();
      if (uniDoc.exists) {
        universityName = uniDoc.data()?['name'] as String? ?? '';
      }
    }

    return UserProfileModel.fromMap(data, universityName: universityName);
  }

  // ── Update display name ────────────────────────────────────────────────
  Future<void> updateName(String name) async {
    final uid = currentUid;
    if (uid == null) return;
    await _firestore.collection('users').doc(uid).update({'name': name});
  }

  // ── Update profile image URL ───────────────────────────────────────────
  Future<void> updateProfileImage(String url) async {
    final uid = currentUid;
    if (uid == null) return;
    await _firestore
        .collection('users')
        .doc(uid)
        .update({'profileImage': url});
  }

  // ── Change password via Firebase Auth ─────────────────────────────────
  Future<void> changePassword(String newPassword) async {
    final user = _auth.currentUser;
    if (user == null) throw Exception('Not authenticated');
    await user.updatePassword(newPassword);
  }

  // ── Sign out ───────────────────────────────────────────────────────────
  Future<void> signOut() async {
    await _auth.signOut();
  }
}
