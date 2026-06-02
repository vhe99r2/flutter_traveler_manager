import 'dart:convert';

import 'package:tmo_institution/features/signup/domain/entities/user/user.dart';

UserModel userModelFromJson(String str) => UserModel.fromJson(json.decode(str));

String userModelToJson(User data) => json.encode(data.toJson());

class UserModel extends User {
  const UserModel({
    required super.userId,
    required super.name,
    required super.token,
    required super.email,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) => UserModel(
        userId: json["userId"],
        name: json["name"],
        token: json["token"],
        email: json["email"],
      );

  @override
  Map<String, dynamic> toJson() => {
        "userId": userId,
        "name": name,
        "token": token,
        "email": email,
      };
}
