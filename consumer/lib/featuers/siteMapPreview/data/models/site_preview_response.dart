import 'package:tmo/featuers/explore/data/models/tmo_site_near_by_items.dart';
import 'package:tmo/featuers/siteMapPreview/data/models/site_preview_response_data.dart';

class SitePreviewResponse {
  final SitePreviewResponseData data;
  final String? message;
  final String? error;
  final int statusCode;

  SitePreviewResponse({
    required this.data,
    this.message,
    this.error,
    required this.statusCode,
  });

  factory SitePreviewResponse.fromJson(Map<String, dynamic> json) {
    return SitePreviewResponse(
      data: json['data'] != null ? SitePreviewResponseData.fromJson(json['data']) : SitePreviewResponseData(),
      message: json['message'],
      error: json['error'],
      statusCode: json['statusCode'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'data': data,
      'message': message,
      'error': error,
      'statusCode': statusCode,
    };
  }
}
