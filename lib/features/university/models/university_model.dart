import 'package:cloud_firestore/cloud_firestore.dart';

class UniversityModel {
  final String id;
  final String name;
  final String logo;
  final int memberCount;
  final int messageCount;
  final String status;
  final DateTime createdAt;

  UniversityModel({
    required this.id,
    required this.name,
    this.logo = '',
    this.memberCount = 0,
    this.messageCount = 0,
    this.status = 'active',
    required this.createdAt,
  });

  factory UniversityModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return UniversityModel(
      id: doc.id,
      name: data['name'] ?? '',
      logo: data['logo'] ?? '',
      memberCount: data['memberCount'] ?? 0,
      messageCount: data['messageCount'] ?? 0,
      status: data['status'] ?? 'active',
      createdAt: (data['createdAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
    );
  }

  Map<String, dynamic> toFirestore() {
    return {
      'name': name,
      'logo': logo,
      'memberCount': memberCount,
      'messageCount': messageCount,
      'status': status,
      'createdAt': Timestamp.fromDate(createdAt),
    };
  }
}
