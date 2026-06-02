import 'dart:convert';

import 'OrganizationDashboardData.dart';

OrganizationDashboardResponse organizationDashboardResponseFromJson(
        String str) =>
    OrganizationDashboardResponse.fromJson(json.decode(str));
String organizationDashboardResponseToJson(
        OrganizationDashboardResponse data) =>
    json.encode(data.toJson());

class OrganizationDashboardResponse {
  OrganizationDashboardResponse({
    OrganizationDashboardData? data,
    String? message,
    dynamic error,
    num? statusCode,
  }) {
    _data = data;
    _message = message;
    _error = error;
    _statusCode = statusCode;
  }
  OrganizationDashboardResponse.fromJson(dynamic json) {
    _data = (json == "" || json['data'] == null)
        ? null
        : OrganizationDashboardData.fromJson(json['data']);
    _message = (json == "") ? "" : json['message'] ?? "";
    _error = (json == "") ? "" : json['error'] ?? "";
    _statusCode = (json == "") ? null : json['statusCode'] ?? "";
  }
  OrganizationDashboardData? _data;
  String? _message;
  dynamic _error;
  num? _statusCode;

  OrganizationDashboardData? get data => _data;
  String? get message => _message;
  dynamic get error => _error;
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
