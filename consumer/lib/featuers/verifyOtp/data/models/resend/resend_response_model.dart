import 'dart:convert';



class ResendVerifyOtpResponseModel {
  final String message;
  final int statusCode;
  final String? error;


  ResendVerifyOtpResponseModel({
    required this.message,
    required this.statusCode,
    required this.error,
  });

  factory ResendVerifyOtpResponseModel.fromJson(Map<String, dynamic> json) =>
      ResendVerifyOtpResponseModel(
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


