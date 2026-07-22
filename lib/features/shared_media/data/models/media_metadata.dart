import 'package:cloud_firestore/cloud_firestore.dart';

enum MediaType { image, video, voice, poster }

class MediaMetadata {
  final String url;
  final MediaType type;
  final String? fileName;
  final String? uploadedBy;
  final DateTime timestamp;
  final Map<String, dynamic>? extraData;

  MediaMetadata({
    required this.url,
    required this.type,
    this.fileName,
    this.uploadedBy,
    required this.timestamp,
    this.extraData,
  });

  Map<String, dynamic> toMap() {
    return {
      'url': url,
      'type': type.name,
      'fileName': fileName,
      'uploadedBy': uploadedBy,
      'timestamp': FieldValue.serverTimestamp(),
      'extraData': extraData,
    };
  }

  factory MediaMetadata.fromMap(Map<String, dynamic> map) {
    return MediaMetadata(
      url: map['url'] ?? '',
      type: MediaType.values.firstWhere(
        (e) => e.name == map['type'],
        orElse: () => MediaType.image,
      ),
      fileName: map['fileName'],
      uploadedBy: map['uploadedBy'],
      timestamp: (map['timestamp'] as Timestamp?)?.toDate() ?? DateTime.now(),
      extraData: map['extraData'],
    );
  }
}
