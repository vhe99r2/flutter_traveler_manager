import 'dart:convert';
import 'package:tmo_institution/features/organization_permission_sets/data/models/OrganizationPermissionDataItems.dart';

OrganizationPermissionResponse OrganizationPermissionResponseFromJson(
        String str) =>
    OrganizationPermissionResponse.fromJson(json.decode(str));

class OrganizationPermissionResponse {
  OrganizationPermissionResponse({
    List<OrganizationPermissionDataItems>? data,
    String? message,
    dynamic error,
    num? statusCode,
  }) {
    _data = data;
    _message = message;
    _error = error;
    _statusCode = statusCode;
  }

  OrganizationPermissionResponse.fromJson(dynamic json) {
    if (json['data'] != null) {
      _data = [];
      json['data'].forEach((v) {
        _data?.add(OrganizationPermissionDataItems.fromJson(v));
      });
    }

    _message = json['message'];
    _error = json['error'];
    _statusCode = json['statusCode'];
  }
  List<OrganizationPermissionDataItems>? _data;
  String? _message;
  dynamic _error;
  num? _statusCode;

  List<OrganizationPermissionDataItems>? get data => _data;
  String? get message => _message;
  dynamic get error => _error;
  num? get statusCode => _statusCode;
}
