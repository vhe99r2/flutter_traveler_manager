import 'dart:convert';

import 'package:tmo/featuers/organizationView/organizations_item/data/models/organizations_user/OrganizationsItemData.dart';

OrganizationsItemResponse connnectedTravelerResponseFromJson(String str) =>
    OrganizationsItemResponse.fromJson(json.decode(str));
String connnectedTravelerResponseToJson(OrganizationsItemResponse data) =>
    json.encode(data.toJson());

class OrganizationsItemResponse {
  OrganizationsItemResponse({
    OrganizationsItemData? data,
    String? message,
    dynamic error,
    num? statusCode,
  }) {
    _data = data;
    _message = message;
    _error = error;
    _statusCode = statusCode;
  }

  OrganizationsItemResponse.fromJson(dynamic json) {
    _data = json['data'] != null
        ? OrganizationsItemData.fromJson(json['data'])
        : null;
    _message = json['message'];
    _error = json['error'];
    _statusCode = json['statusCode'];
  }
  OrganizationsItemData? _data;
  String? _message;
  dynamic _error;
  num? _statusCode;

  OrganizationsItemData? get data => _data;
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
