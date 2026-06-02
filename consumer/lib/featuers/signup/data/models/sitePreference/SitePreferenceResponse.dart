
import 'dart:convert';
import 'SitePreferenceData.dart';

SitePreferenceResponse sitePreferenceResponseFromJson(String str) => SitePreferenceResponse.fromJson(json.decode(str));
String sitePreferenceResponseToJson(SitePreferenceResponse data) => json.encode(data.toJson());
class SitePreferenceResponse {
  SitePreferenceResponse({
      List<SitePreferenceData>? data,
      String? message, 
      dynamic error, 
      num? statusCode,}){
    _data = data;
    _message = message;
    _error = error;
    _statusCode = statusCode;
}

  SitePreferenceResponse.fromJson(dynamic json) {
    if (json['data'] != null) {
      _data = [];
      json['data'].forEach((v) {
        _data?.add(SitePreferenceData.fromJson(v));
      });
    }
    _message = json['message'];
    _error = json['error'];
    _statusCode = json['statusCode'];
  }
  List<SitePreferenceData>? _data;
  String? _message;
  dynamic _error;
  num? _statusCode;

  List<SitePreferenceData>? get data => _data;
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