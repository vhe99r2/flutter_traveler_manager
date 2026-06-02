import 'dart:convert';



class EmailVerifyResponseModel {
  final String message;
  final int statusCode;
  final String? error;


  EmailVerifyResponseModel({
    required this.message,
    required this.statusCode,
    required this.error,
  });

  factory EmailVerifyResponseModel.fromJson(Map<String, dynamic> json) =>
      EmailVerifyResponseModel(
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


