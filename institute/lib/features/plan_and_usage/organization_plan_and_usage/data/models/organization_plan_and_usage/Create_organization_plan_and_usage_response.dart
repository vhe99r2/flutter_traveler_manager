import '../OrganizationPlanAndUsageDataItems.dart';
import 'dart:convert';

CreateOrganizationPlanAndUsageResponse
    createOrganizationPlanAndUsageResponseFromJson(String str) =>
        CreateOrganizationPlanAndUsageResponse.fromJson(json.decode(str));
String createOrganizationPlanAndUsageResponseToJson(
        CreateOrganizationPlanAndUsageResponse data) =>
    json.encode(data.toJson());

class CreateOrganizationPlanAndUsageResponse {
  CreateOrganizationPlanAndUsageResponse({
    OrganizationPlanAndUsageDataItems? data,
    String? message,
    String? error,
    num? statusCode,
  }) {
    _data = data;
    _message = message;
    _error = error;
    _statusCode = statusCode;
  }

  CreateOrganizationPlanAndUsageResponse.fromJson(dynamic json) {
    _data = json['data'] != null
        ? OrganizationPlanAndUsageDataItems.fromJson(json['data'])
        : null;
    _message = json['message'];
    _error = json['error'];
    _statusCode = json['statusCode'];
  }
  OrganizationPlanAndUsageDataItems? _data;
  String? _message;
  String? _error;
  num? _statusCode;

  OrganizationPlanAndUsageDataItems? get data => _data;
  String? get message => _message;
  String? get error => _error;
  num? get statusCode => _statusCode;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    if (_data != null) {
      map['data'] = _data?.toJson();
    }
    map['message'] = _message;
    map['error'] = _error;
    map['statusCode'] = _statusCode;
    return map;
  }
}
