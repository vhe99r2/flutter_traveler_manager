import 'organization_plan_and_usage_detail_data.dart';

class OrganizationPlanAndUsageDetailResponse {
  OrganizationPlanAndUsageDetailResponse({
    required this.data,
    required this.message,
    this.error,
    required this.statusCode,
  });

  List<OrganizationPlanAndUsageDetailData> data;
  String message;
  dynamic error;
  int statusCode;

  factory OrganizationPlanAndUsageDetailResponse.fromJson(
          Map<String, dynamic> json) =>
      OrganizationPlanAndUsageDetailResponse(
        data: List<OrganizationPlanAndUsageDetailData>.from(json["data"]
            .map((x) => OrganizationPlanAndUsageDetailData.fromJson(x))),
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

