
import 'dart:convert';

import 'SavePhotoData.dart';

SavePhotoResponse savePhotoResponseFromJson(String str) => SavePhotoResponse.fromJson(json.decode(str));
String savePhotoResponseToJson(SavePhotoResponse data) => json.encode(data.toJson());
class SavePhotoResponse {
  SavePhotoResponse({
    SavePhotoData? data,
      String? message, 
      dynamic error, 
      num? statusCode,}){
    _data = data;
    _message = message;
    _error = error;
    _statusCode = statusCode;
}

  SavePhotoResponse.fromJson(dynamic json) {
    _data = json['data'] != null ? SavePhotoData.fromJson(json['data']) : null;
    _message = json['message'];
    _error = json['error'];
    _statusCode = json['statusCode'];
  }
  SavePhotoData? _data;
  String? _message;
  dynamic _error;
  num? _statusCode;

  SavePhotoData? get data => _data;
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