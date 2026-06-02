
import 'dart:convert';

import 'CreateOrgDescriptionData.dart';

CreateOrganizationDescriptionResponse createUserEmailBodyResponseFromJson(String str) => CreateOrganizationDescriptionResponse.fromJson(json.decode(str));
String createUserEmailBodyResponseToJson(CreateOrganizationDescriptionResponse data) => json.encode(data.toJson());
class CreateOrganizationDescriptionResponse {
  CreateOrganizationDescriptionResponse({
    CreateOrgDescriptionData? data,
      String? message, 
      dynamic error, 
      num? statusCode,}){
    _data = data;
    _message = message;
    _error = error;
    _statusCode = statusCode;
}

  CreateOrganizationDescriptionResponse.fromJson(dynamic json) {
    _data = json['data'] != null ? CreateOrgDescriptionData.fromJson(json['data']) : null;
    _message = json['message'];
    _error = json['error'];
    _statusCode = json['statusCode'];
  }

  CreateOrgDescriptionData? _data;
  String? _message;
  dynamic _error;
  num? _statusCode;

  CreateOrgDescriptionData? get data => _data;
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