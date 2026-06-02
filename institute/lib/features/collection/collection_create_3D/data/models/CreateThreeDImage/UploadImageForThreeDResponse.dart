
import 'dart:convert';
import 'UploadImageForThreeDData.dart';

UploadImageForThreeDResponse uploadImageForThreeDResponseFromJson(String str) => UploadImageForThreeDResponse.fromJson(json.decode(str));
String uploadImageForThreeDResponseToJson(UploadImageForThreeDResponse data) => json.encode(data.toJson());
class UploadImageForThreeDResponse {
  UploadImageForThreeDResponse({
    UploadImageForThreeDData? data,
      String? message, 
      dynamic error, 
      num? statusCode,}){
    _data = data;
    _message = message;
    _error = error;
    _statusCode = statusCode;
}

  UploadImageForThreeDResponse.fromJson(dynamic json) {
    _data = json['data'] != null ? UploadImageForThreeDData.fromJson(json['data']) : null;
    _message = json['message'];
    _error = json['error'];
    _statusCode = json['statusCode'];
  }
  UploadImageForThreeDData? _data;
  String? _message;
  dynamic _error;
  num? _statusCode;

  UploadImageForThreeDData? get data => _data;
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