import 'dart:convert';

LanguageResponse languageResponseFromJson(String str) =>
    LanguageResponse.fromJson(json.decode(str));

String languageResponseToJson(LanguageResponse data) =>
    json.encode(data.toJson());

class LanguageResponse {
  LanguageResponse({
    required this.data,
    required this.message,
    this.error,
    required this.statusCode,
  });

  List<LanguageData> data;
  String message;
  dynamic error;
  int statusCode;

  factory LanguageResponse.fromJson(Map<String, dynamic> json) =>
      LanguageResponse(
        data: List<LanguageData>.from(
            json["data"].map((x) => LanguageData.fromJson(x))),
        message: json["message"],
        error: json["error"],
        statusCode: json["statusCode"],
      );

  Map<String, dynamic> toJson() => {
        "data": List<LanguageData>.from(data.map((x) => x.toJson())),
        "message": message,
        "error": error,
        "statusCode": statusCode,
      };
}

class LanguageData {
  LanguageData({
    required this.id,
    required this.language,
    required this.code,
    required this.status,
  });

   int id;
  String language;
  String code;
  bool  status;

  factory LanguageData.fromJson(Map<String, dynamic> json) => LanguageData(
       id: json["id"],
        language: json["name"],
        code: json["code"],
        status: json["status"],
      );

  Map<String, dynamic> toJson() => {
         "id":id,
        "name": language,
        "code": code,
        "status": status,
      };
}
