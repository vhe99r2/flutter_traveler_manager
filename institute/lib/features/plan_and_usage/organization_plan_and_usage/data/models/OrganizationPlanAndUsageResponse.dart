import 'dart:convert';

import 'package:tmo_institution/features/plan_and_usage/organization_plan_and_usage/data/models/OrganizationPlanAndUsageDataItems.dart';

OrganizationPlanAndUsageResponse OrganizationPlanAndUsageResponseFromJson(
        String str) =>
    OrganizationPlanAndUsageResponse.fromJson(json.decode(str));

class OrganizationPlanAndUsageResponse {
  OrganizationPlanAndUsageResponse({
    List<OrganizationPlanAndUsageDataItems>? data,
    String? message,
    dynamic error,
    num? statusCode,
  }) {
    _data = data;
    _message = message;
    _error = error;
    _statusCode = statusCode;
  }

  OrganizationPlanAndUsageResponse.fromJson(dynamic json) {
    if (json['data'] != null) {
      _data = [];
      json['data'].forEach((v) {
        _data?.add(OrganizationPlanAndUsageDataItems.fromJson(v));
      });
    }

    _message = json['message'];
    _error = json['error'];
    _statusCode = json['statusCode'];
  }
  List<OrganizationPlanAndUsageDataItems>? _data;
  String? _message;
  dynamic _error;
  num? _statusCode;

  List<OrganizationPlanAndUsageDataItems>? get data => _data;
  String? get message => _message;
  dynamic get error => _error;
  num? get statusCode => _statusCode;
}
