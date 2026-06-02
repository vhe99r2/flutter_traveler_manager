import 'CuratorProfileData.dart';
import 'dart:convert';

CuratorProfileDetailResponse curatorProfileDetailResponseFromJson(String str) => CuratorProfileDetailResponse.fromJson(json.decode(str));
String curatorProfileDetailResponseToJson(CuratorProfileDetailResponse data) => json.encode(data.toJson());
class CuratorProfileDetailResponse {
  CuratorProfileDetailResponse({
    CuratorProfileData? data,
      String? message, 
      dynamic error, 
      num? statusCode,}){
    _data = data;
    _message = message;
    _error = error;
    _statusCode = statusCode;
}

  CuratorProfileDetailResponse.fromJson(dynamic json) {
    _data = json['data'] != null ? CuratorProfileData.fromJson(json['data']) : null;
    _message = json['message'];
    _error = json['error'];
    _statusCode = json['statusCode'];
  }
  CuratorProfileData? _data;
  String? _message;
  dynamic _error;
  num? _statusCode;

  CuratorProfileData? get data => _data;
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