import 'dart:convert';
import 'user_model.dart';



class AuthenticationResponseModel {
  final String message;
  final int statusCode;
  final String? error;


   AuthenticationResponseModel({
    required this.message,
    required this.statusCode,
    required this.error,
  });

  factory AuthenticationResponseModel.fromJson(Map<String, dynamic> json) =>
      AuthenticationResponseModel(
        message: json["message"],
        statusCode: json["statusCode"],
        error: json["error"],

      );

  Map<String, dynamic> toJson() => {
        "message": message,
        "statusCode":statusCode,
        "error": error,

      };
}


