
import 'dart:convert';
import 'SpecificUserData.dart';

SpecificUserSearchResponse specificUserSearchResponseFromJson(String str) => SpecificUserSearchResponse.fromJson(json.decode(str));
String specificUserSearchResponseToJson(SpecificUserSearchResponse data) => json.encode(data.toJson());
class SpecificUserSearchResponse {
  SpecificUserSearchResponse({
      List<SpecificUserData>? data,
      String? message, 
      dynamic error, 
      num? statusCode,}){
    _data = data;
    _message = message;
    _error = error;
    _statusCode = statusCode;
}

  SpecificUserSearchResponse.fromJson(dynamic json) {
    if (json['data'] != null) {
      _data = [];
      json['data'].forEach((v) {
        _data?.add(SpecificUserData.fromJson(v));
      });
    }
    _message = json['message'];
    _error = json['error'];
    _statusCode = json['statusCode'];
  }
  List<SpecificUserData>? _data;
  String? _message;
  dynamic _error;
  num? _statusCode;

  List<SpecificUserData>? get data => _data;
  String? get message => _message;
  dynamic get error => _error;
  num? get statusCode => _statusCode;
  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    if (_data != null) {
      map['data'] = _data?.map((v) => v.toJson()).toList();
    }
    map['message'] = _message;
    map['error'] = _error;
    map['statusCode'] = _statusCode;
    return map;
  }

}