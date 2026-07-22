import 'dart:convert';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:http/http.dart' as http;
import 'package:flutter/foundation.dart';
import '../../models/message_model.dart';

class ChatService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  String? get currentUserId => _auth.currentUser?.uid;
  String get currentUserName =>
      _auth.currentUser?.displayName ?? _auth.currentUser?.email?.split('@').first ?? 'User';

  Stream<List<MessageModel>> getMessagesStream(String universityId) {
    return _firestore
        .collection('communities')
        .doc(universityId)
        .collection('messages')
        .orderBy('timestamp', descending: false)
        .snapshots()
        .map((snapshot) =>
            snapshot.docs.map((doc) => MessageModel.fromFirestore(doc)).toList());
  }

  Future<void> sendMessage(String universityId, String messageText) async {
    if (currentUserId == null || messageText.trim().isEmpty) return;

    final user = _auth.currentUser;
    if (user == null) return;
    
    final idToken = await user.getIdToken();
    if (idToken == null) throw Exception("User is not authenticated");

    // We can use 10.0.2.2 for Android emulator or localhost for web/iOS
    final backendUrl = kIsWeb ? 'http://localhost:3000' : 'http://10.0.2.2:3000';
    
    final response = await http.post(
      Uri.parse('$backendUrl/messages/send'),
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $idToken',
      },
      body: jsonEncode({
        'communityId': universityId,
        'message': messageText.trim(),
      }),
    );

    if (response.statusCode != 200) {
      final body = jsonDecode(response.body);
      throw Exception(body['error'] ?? 'Message blocked or failed to send');
    }

    // On success, the backend has already saved the message to Firestore.
    // The StreamBuilder will automatically pick it up and refresh the UI!
  }

  Future<void> sendImageMessage(String universityId, String mediaUrl, {String? caption}) async {
    if (currentUserId == null) return;

    final message = MessageModel(
      id: '',
      senderId: currentUserId!,
      senderName: currentUserName,
      message: caption ?? '',
      type: 'image',
      mediaUrl: mediaUrl,
      timestamp: DateTime.now(),
    );

    await _firestore
        .collection('communities')
        .doc(universityId)
        .collection('messages')
        .add(message.toFirestore());

    await _firestore.collection('universities').doc(universityId).update({
      'messageCount': FieldValue.increment(1),
    });
  }

  Future<void> sendVoiceMessage(String universityId, String voiceUrl, int duration) async {
    if (currentUserId == null) return;

    final message = MessageModel(
      id: '',
      senderId: currentUserId!,
      senderName: currentUserName,
      message: '',
      type: 'voice',
      voiceUrl: voiceUrl,
      duration: duration,
      timestamp: DateTime.now(),
    );

    await _firestore
        .collection('communities')
        .doc(universityId)
        .collection('messages')
        .add(message.toFirestore());

    await _firestore.collection('universities').doc(universityId).update({
      'messageCount': FieldValue.increment(1),
    });
  }

  Future<void> joinCommunity(String universityId) async {
    if (currentUserId == null) return;

    final userRef = _firestore.collection('users').doc(currentUserId);
    final memberRef = _firestore
        .collection('communities')
        .doc(universityId)
        .collection('members')
        .doc(currentUserId);

    final memberSnap = await memberRef.get();
    if (!memberSnap.exists) {
      // Add membership record
      await memberRef.set({'joinedAt': Timestamp.now()});

      // Save universityId on user doc
      await userRef.set({
        'universityId': universityId,
        'email': _auth.currentUser?.email ?? '',
        'name': currentUserName,
      }, SetOptions(merge: true));

      // Increment memberCount
      await _firestore.collection('universities').doc(universityId).update({
        'memberCount': FieldValue.increment(1),
      });
    }
  }
}
