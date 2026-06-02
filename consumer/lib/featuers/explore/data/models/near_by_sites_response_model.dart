import 'dart:convert';

class NearBySitesResponseModel {
  final String? message;
  final String? error;
  final int? statusCode;

  const NearBySitesResponseModel({
    required this.message,
    required this.error,
    required this.statusCode,
  });

  factory NearBySitesResponseModel.fromJson(Map<String, dynamic> json) =>
      NearBySitesResponseModel(
        message: json["message"],
        error: json["error"],
        statusCode: json["statusCode"],
      );

  Map<String, dynamic> toJson() => {
        "message": message,
        "statusCode":statusCode,
        "error": error,
      };
}
