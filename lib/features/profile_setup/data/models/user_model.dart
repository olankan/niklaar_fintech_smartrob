import 'package:niklaar_fintech_smartrob/features/profile_setup/domain/entities/user_entity.dart';

class UserModel extends UserEntity {
  final String? accessToken;
  final String? refreshToken;

  const UserModel({
    super.id,
    super.email,
    super.firstName,
    super.lastName,
    super.phoneNumber,
    super.profileId,
    super.isVerified,
    this.accessToken,
    this.refreshToken,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    // Determine structure based on API response
    final data = json['data'] is Map<String, dynamic> ? json['data'] : json;

    // Extract tokens if they exist at root or in data
    String? access;
    String? refresh;

    if (json.containsKey('data') && json['data'] is Map) {
      final d = json['data'];
      if (d.containsKey('access')) access = d['access'];
      if (d.containsKey('token')) access = d['token'];
      if (d.containsKey('refresh')) refresh = d['refresh'];
    }
    if (access == null && json.containsKey('token')) access = json['token'];

    return UserModel(
      id: data['id']?.toString(),
      email: data['email'],
      firstName: data['first_name'],
      lastName: data['last_name'],
      phoneNumber: data['phone_number'],
      profileId: data['profile_id']?.toString(),
      isVerified: data['is_verified'] ?? false,
      accessToken: access,
      refreshToken: refresh,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'email': email,
      'first_name': firstName,
      'last_name': lastName,
      'phone_number': phoneNumber,
      'profile_id': profileId,
      'is_verified': isVerified,
    };
  }
}
