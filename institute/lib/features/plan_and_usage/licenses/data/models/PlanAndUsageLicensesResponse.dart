import 'dart:convert';
import 'package:tmo_institution/features/plan_and_usage/licenses/data/models/PlanAndUsageLicensesDataItems.dart';

PlanAndUsageLicensesResponse PlanAndUsageLicensesResponseFromJson(String str) =>
    PlanAndUsageLicensesResponse.fromJson(json.decode(str));
String PlanAndUsageLicensesResponseToJson(PlanAndUsageLicensesResponse data) =>
    json.encode(data.toJson());

class PlanAndUsageLicensesResponse {
  PlanAndUsageLicensesResponse({
    required this.data,
    required this.message,
    this.error,
    required this.statusCode,
  });

  List<PlanAndUsageLicensesDataItems> data;
  String message;
  dynamic error;
  int statusCode;

  factory PlanAndUsageLicensesResponse.fromJson(Map<String, dynamic> json) =>
      PlanAndUsageLicensesResponse(
        data: List<PlanAndUsageLicensesDataItems>.from(
            json["data"].map((x) => PlanAndUsageLicensesDataItems.fromJson(x))),
        message: json["message"],
        error: json["error"],
        statusCode: json["statusCode"],
      );

  Map<String, dynamic> toJson() => {
        "data": List<dynamic>.from(data.map((x) => x.toJson())),
        "message": message,
        "error": error,
        "statusCode": statusCode,
      };
}
