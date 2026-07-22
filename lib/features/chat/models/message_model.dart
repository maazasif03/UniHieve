import 'package:cloud_firestore/cloud_firestore.dart';

class MessageModel {
  final String id;
  final String senderId;
  final String senderName;
  final String message;
  final String type;
  final DateTime timestamp;
  final String? mediaUrl; // Cloudinary media URL for images/posters
  final String? voiceUrl; // Cloudinary URL for voice messages
  final int? duration; // Voice message duration in seconds

  MessageModel({
    required this.id,
    required this.senderId,
    required this.senderName,
    required this.message,
    this.type = 'text',
    required this.timestamp,
    this.mediaUrl,
    this.voiceUrl,
    this.duration,
  });

  factory MessageModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return MessageModel(
      id: doc.id,
      senderId: data['senderId'] ?? '',
      senderName: data['senderName'] ?? 'Unknown',
      message: data['message'] ?? '',
      type: data['type'] ?? 'text',
      mediaUrl: data['mediaUrl'],
      voiceUrl: data['voiceUrl'],
      duration: data['duration'] as int?,
      timestamp: (data['timestamp'] as Timestamp?)?.toDate() ?? DateTime.now(),
    );
  }

  Map<String, dynamic> toFirestore() {
    return {
      'senderId': senderId,
      'senderName': senderName,
      'message': message,
      'type': type,
      if (mediaUrl != null) 'mediaUrl': mediaUrl,
      if (voiceUrl != null) 'voiceUrl': voiceUrl,
      if (duration != null) 'duration': duration,
      'timestamp': Timestamp.fromDate(timestamp),
    };
  }
}
