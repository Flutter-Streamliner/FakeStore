import '../../domain/entities/user.dart';

class UserModel {
  final int id;
  final String email;
  final String name;
  final String role;
  final String avatar;

  UserModel({
    required this.id,
    required this.email,
    required this.name,
    required this.role,
    required this.avatar,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) => UserModel(
        id: json['id'] as int,
        email: json['email'] as String,
        name: json['name'] as String,
        role: json['role'] as String,
        avatar: json['avatar'] as String,
      );

  User toEntity() => User(
        id: id,
        email: email,
        name: name,
        role: role,
        avatar: avatar,
      );
}
