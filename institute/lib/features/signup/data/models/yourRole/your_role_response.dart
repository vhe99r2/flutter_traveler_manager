

import 'dart:convert';
import 'your_role_data.dart';

YourRoleResponse yourRoleResponseFromJson(String str) => YourRoleResponse.fromJson(json.decode(str));
String yourRoleResponseToJson(YourRoleResponse data) => json.encode(data.toJson());
class YourRoleResponse {
  YourRoleResponse({
    YourRoleData? data,
      String? message, 
      dynamic error, 
      num? statusCode,}){
    _data = data;
    _message = message;
    _error = error;
    _statusCode = statusCode;
}

  YourRoleResponse.fromJson(dynamic json) {
    _data = json['data'] != null ? YourRoleData.fromJson(json['data']) : null;
    _message = json['message'];
    _error = json['error'];
    _statusCode = json['statusCode'];
  }
  YourRoleData? _data;
  String? _message;
  dynamic _error;
  num? _statusCode;

  YourRoleData? get data => _data;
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