class UserProfileModel {
  final String uid;
  final String name;
  final String email;
  final String universityId;
  final String universityName;
  final String? profileImage;

  const UserProfileModel({
    required this.uid,
    required this.name,
    required this.email,
    required this.universityId,
    this.universityName = '',
    this.profileImage,
  });

  factory UserProfileModel.fromMap(Map<String, dynamic> map, {String universityName = ''}) {
    return UserProfileModel(
      uid: map['uid'] as String? ?? '',
      name: map['name'] as String? ?? '',
      email: map['email'] as String? ?? '',
      universityId: map['universityId'] as String? ?? '',
      universityName: universityName,
      profileImage: map['profileImage'] as String?,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'uid': uid,
      'name': name,
      'email': email,
      'universityId': universityId,
      'profileImage': profileImage,
    };
  }

  UserProfileModel copyWith({
    String? name,
    String? profileImage,
    String? universityName,
  }) {
    return UserProfileModel(
      uid: uid,
      name: name ?? this.name,
      email: email,
      universityId: universityId,
      universityName: universityName ?? this.universityName,
      profileImage: profileImage ?? this.profileImage,
    );
  }
}
