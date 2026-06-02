import 'dart:convert';
import 'user_model.dart';



class AuthenticationResponseModel {
  final String message;
  final bool success;
  final UserModel user;

  const AuthenticationResponseModel({
    required this.message,
    required this.success,
    required this.user,
  });

  factory AuthenticationResponseModel.fromJson(Map<String, dynamic> json) =>
      AuthenticationResponseModel(
        message: json["message"],
        success: json["success"],
        user: UserModel.fromJson(json["data"]),
      );

  Map<String, dynamic> toJson() => {
        "message": message,
        "success":success,
        "user": user.toJson(),
      };
}
