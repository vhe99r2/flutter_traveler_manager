import 'SiteDetailData.dart';
import 'dart:convert';

SiteDetailResponse siteDetailResponseFromJson(String str) => SiteDetailResponse.fromJson(json.decode(str));
String siteDetailResponseToJson(SiteDetailResponse data) => json.encode(data.toJson());
class SiteDetailResponse {
  SiteDetailResponse({
    SiteDetailData? data,
      String? message, 
      dynamic error, 
      num? statusCode,}){
    _data = data;
    _message = message;
    _error = error;
    _statusCode = statusCode;
}

  SiteDetailResponse.fromJson(dynamic json) {
    _data = json['data'] != null ? SiteDetailData.fromJson(json['data']) : null;
    _message = json['message'];
    _error = json['error'];
    _statusCode = json['statusCode'];
  }
  SiteDetailData? _data;
  String? _message;
  dynamic _error;
  num? _statusCode;

  SiteDetailData? get data => _data;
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