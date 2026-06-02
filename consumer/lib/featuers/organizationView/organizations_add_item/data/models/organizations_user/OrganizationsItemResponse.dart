import 'dart:convert';

import 'package:tmo/featuers/organizationView/organizations_add_item/data/models/organizations_user/OrganizationsItemData.dart';

OrganizationsAddItemResponse connnectedTravelerResponseFromJson(String str) =>
    OrganizationsAddItemResponse.fromJson(json.decode(str));
String connnectedTravelerResponseToJson(OrganizationsAddItemResponse data) =>
    json.encode(data.toJson());

class OrganizationsAddItemResponse {
  OrganizationsAddItemResponse({
    OrganizationsAddItemData? data,
    String? message,
    dynamic error,
    num? statusCode,
  }) {
    _data = data;
    _message = message;
    _error = error;
    _statusCode = statusCode;
  }

  OrganizationsAddItemResponse.fromJson(dynamic json) {
    _data = json['data'] != null
        ? OrganizationsAddItemData.fromJson(json['data'])
        : null;
    _message = json['message'];
    _error = json['error'];
    _statusCode = json['statusCode'];
  }
  OrganizationsAddItemData? _data;
  String? _message;
  dynamic _error;
  num? _statusCode;

  OrganizationsAddItemData? get data => _data;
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
