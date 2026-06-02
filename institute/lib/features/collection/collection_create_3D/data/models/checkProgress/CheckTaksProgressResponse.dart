
import 'dart:convert';
import 'TaskData.dart';

CheckTaskProgressResponse checkTaksProgressResponseFromJson(String str) => CheckTaskProgressResponse.fromJson(json.decode(str));
String checkTaksProgressResponseToJson(CheckTaskProgressResponse data) => json.encode(data.toJson());
class CheckTaskProgressResponse {
  CheckTaskProgressResponse({
    TaskData? data,
      String? message, 
      dynamic error, 
      num? statusCode,}){
    _data = data;
    _message = message;
    _error = error;
    _statusCode = statusCode;
}

  CheckTaskProgressResponse.fromJson(dynamic json) {
    _data = json['data'] != null ? TaskData.fromJson(json['data']) : null;
    _message = json['message'];
    _error = json['error'];
    _statusCode = json['statusCode'];
  }
  TaskData? _data;
  String? _message;
  dynamic _error;
  num? _statusCode;

  TaskData? get data => _data;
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