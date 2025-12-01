import 'package:lab3_pam/domain/entities/user.dart';

class UserModel extends User {
  const UserModel({
    required super.name,
    required super.location,
    required super.profileImage,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      name: json['name'] as String,
      location: json['location'] as String,
      profileImage: json['profile_image'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'location': location,
      'profile_image': profileImage,
    };
  }
}
