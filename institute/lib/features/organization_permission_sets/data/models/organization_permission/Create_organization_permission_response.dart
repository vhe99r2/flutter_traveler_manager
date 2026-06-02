import '../OrganizationPermissionDataItems.dart';
import 'dart:convert';

CreateOrganizationPermissionResponse
    createOrganizationPermissionResponseFromJson(String str) =>
        CreateOrganizationPermissionResponse.fromJson(json.decode(str));
String createOrganizationPermissionResponseToJson(
        CreateOrganizationPermissionResponse data) =>
    json.encode(data.toJson());

class CreateOrganizationPermissionResponse {
  CreateOrganizationPermissionResponse({
    OrganizationPermissionDataItems? data,
    String? message,
    String? error,
    num? statusCode,
  }) {
    _data = data;
    _message = message;
    _error = error;
    _statusCode = statusCode;
  }

  CreateOrganizationPermissionResponse.fromJson(dynamic json) {
    _data = json['data'] != null
        ? OrganizationPermissionDataItems.fromJson(json['data'])
        : null;
    _message = json['message'];
    _error = json['error'];
    _statusCode = json['statusCode'];
  }
  OrganizationPermissionDataItems? _data;
  String? _message;
  String? _error;
  num? _statusCode;

  OrganizationPermissionDataItems? get data => _data;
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
