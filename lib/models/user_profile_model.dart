// package:astacala_rescue_mobile/models/user_profile_model.dart

class UserProfileModel {
  final int id;
  final String name;
  final String email;
  final String? phone;
  final String? address;
  final String? profilePictureUrl;
  final String role;
  final String? organization;
  final List<dynamic> emergencyContacts;
  final String joinedAt;
  final bool isActive;
  final String? lastLogin;

  UserProfileModel({
    required this.id,
    required this.name,
    required this.email,
    this.phone,
    this.address,
    this.profilePictureUrl,
    required this.role,
    this.organization,
    required this.emergencyContacts,
    required this.joinedAt,
    required this.isActive,
    this.lastLogin,
  });

  factory UserProfileModel.fromJson(Map<String, dynamic> json) {
    return UserProfileModel(
      id: json['id'],
      name: json['name'],
      email: json['email'],
      phone: json['phone'],
      address: json['address'],
      profilePictureUrl: json['profilePictureUrl'],
      role: json['role'],
      organization: json['organization'],
      emergencyContacts: json['emergencyContacts'] ?? [],
      joinedAt: json['joinedAt'],
      isActive: json['isActive'],
      lastLogin: json['lastLogin'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'phone': phone,
      'address': address,
      'profilePictureUrl': profilePictureUrl,
      'role': role,
      'organization': organization,
      'emergencyContacts': emergencyContacts,
      'joinedAt': joinedAt,
      'isActive': isActive,
      'lastLogin': lastLogin,
    };
  }
}
