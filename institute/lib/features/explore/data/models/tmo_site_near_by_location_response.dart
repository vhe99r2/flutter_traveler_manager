import 'package:tmo_institution/features/explore/data/models/tmo_site_near_by_data.dart';

import 'dart:convert';

TmoSiteNearByLocationResponse tmoSiteNearByLocationResponseFromJson(String str) => TmoSiteNearByLocationResponse.fromJson(json.decode(str));
String tmoSiteNearByLocationResponseToJson(TmoSiteNearByLocationResponse data) => json.encode(data.toJson());
class TmoSiteNearByLocationResponse {
  TmoSiteNearByLocationResponse({
    TmoSiteNearByData? data,
      String? message, 
      dynamic error, 
      num? statusCode,}){
    _data = data;
    _message = message;
    _error = error;
    _statusCode = statusCode;
}

  TmoSiteNearByLocationResponse.fromJson(dynamic json) {
    _data = json['data'] != null ? TmoSiteNearByData.fromJson(json['data']) : null;
    _message = json['message'];
    _error = json['error'];
    _statusCode = json['statusCode'];
  }
  TmoSiteNearByData? _data;
  String? _message;
  dynamic _error;
  num? _statusCode;

  TmoSiteNearByData? get data => _data;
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