import 'dart:convert';

import 'package:tmo_institution/features/signin/domain/entities/user/user.dart';

UserModel userModelFromJson(String str) => UserModel.fromJson(json.decode(str));

String userModelToJson(UserModel data) => json.encode(data.toJson());

class UserModel extends User {
  const UserModel({
    required super.email,
    required super.accessToken,
    required super.refreshToken,
    required super.role,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) => UserModel(
        email: json["email"],
        accessToken: json["accessToken"],
        refreshToken: json["refreshToken"],
        role: json["role"],
      );

  Map<String, dynamic> toJson() => {
        "email": email,
        "accessToken": accessToken,
        "refreshToken": refreshToken,
        "role": role,
      };
}
