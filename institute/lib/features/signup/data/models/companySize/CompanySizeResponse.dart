import 'CompanySizeData.dart';
import 'dart:convert';

CompanySizeResponse companySizeResponseFromJson(String str) => CompanySizeResponse.fromJson(json.decode(str));
String companySizeResponseToJson(CompanySizeResponse data) => json.encode(data.toJson());
class CompanySizeResponse {
  CompanySizeResponse({
    CompanySizeData? data,
      String? message, 
      dynamic error, 
      num? statusCode,}){
    _data = data;
    _message = message;
    _error = error;
    _statusCode = statusCode;
}

  CompanySizeResponse.fromJson(dynamic json) {
    _data = json['data'] != null ? CompanySizeData.fromJson(json['data']) : null;
    _message = json['message'];
    _error = json['error'];
    _statusCode = json['statusCode'];
  }
  CompanySizeData? _data;
  String? _message;
  dynamic _error;
  num? _statusCode;

  CompanySizeData? get data => _data;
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