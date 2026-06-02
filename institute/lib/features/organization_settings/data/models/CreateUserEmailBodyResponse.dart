
import 'dart:convert';

import 'CreateUserEmailBodyData.dart';

CreateUserEmailBodyResponse createUserEmailBodyResponseFromJson(String str) => CreateUserEmailBodyResponse.fromJson(json.decode(str));
String createUserEmailBodyResponseToJson(CreateUserEmailBodyResponse data) => json.encode(data.toJson());
class CreateUserEmailBodyResponse {
  CreateUserEmailBodyResponse({
    CreateUserEmailBodyData? data,
      String? message, 
      dynamic error, 
      num? statusCode,}){
    _data = data;
    _message = message;
    _error = error;
    _statusCode = statusCode;
}

  CreateUserEmailBodyResponse.fromJson(dynamic json) {
    _data = json['data'] != null ? CreateUserEmailBodyData.fromJson(json['data']) : null;
    _message = json['message'];
    _error = json['error'];
    _statusCode = json['statusCode'];
  }

  CreateUserEmailBodyData? _data;
  String? _message;
  dynamic _error;
  num? _statusCode;

  CreateUserEmailBodyData? get data => _data;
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