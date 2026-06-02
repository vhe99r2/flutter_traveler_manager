
import 'dart:convert';

import 'AddConnectionData.dart';

AddTravelerConnectionResponse addTravelerConnectionResponseFromJson(String str) => AddTravelerConnectionResponse.fromJson(json.decode(str));
String addTravelerConnectionResponseToJson(AddTravelerConnectionResponse data) => json.encode(data.toJson());
class AddTravelerConnectionResponse {
  AddTravelerConnectionResponse({
    AddConnectionData? data,
      String? message, 
      dynamic error, 
      num? statusCode,}){
    _data = data;
    _message = message;
    _error = error;
    _statusCode = statusCode;
}

  AddTravelerConnectionResponse.fromJson(dynamic json) {
    _data = json['data'] != null ? AddConnectionData.fromJson(json['data']) : null;
    _message = json['message'];
    _error = json['error'];
    _statusCode = json['statusCode'];
  }
  AddConnectionData? _data;
  String? _message;
  dynamic _error;
  num? _statusCode;

  AddConnectionData? get data => _data;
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