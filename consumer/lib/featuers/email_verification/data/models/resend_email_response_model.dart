import 'dart:convert';



class ResendEmailResponseModel {
  final String message;
  final int statusCode;
  final String? error;


  ResendEmailResponseModel({
    required this.message,
    required this.statusCode,
    required this.error,
  });

  factory ResendEmailResponseModel.fromJson(Map<String, dynamic> json) =>
      ResendEmailResponseModel(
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


