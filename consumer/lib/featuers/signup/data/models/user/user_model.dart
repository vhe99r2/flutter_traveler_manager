import 'dart:convert';

import 'package:tmo/featuers/signup/domain/entities/user/user.dart';





UserModel userModelFromJson(String str) => UserModel.fromJson(json.decode(str));

String userModelToJson(UserModel data) => json.encode(data.toJson());

class UserModel extends User {
  const UserModel({
    required String userId,
    required String name,
    required String token,
    required String email,
  }) : super(
    userId: userId,
    name: name,
    token: token,
    email: email,
  );

  factory UserModel.fromJson(Map<String, dynamic> json) => UserModel(
    userId: json["userId"],
    name: json["name"],
    token: json["token"],
    email: json["email"],
  );

  Map<String, dynamic> toJson() => {
    "userId": userId,
    "name": name,
    "token": token,
    "email": email,
  };
}
