import 'dart:convert';

import 'package:tmo_institution/features/sites/site_select_media/data/models/site_select_media/Site_select_media_dataItems.dart';

SiteSelectMediaDetailResponse SiteSelectMediaDetailResponseFromJson(
        String str) =>
    SiteSelectMediaDetailResponse.fromJson(json.decode(str));
String SiteSelectMediaDetailResponseToJson(
        SiteSelectMediaDetailResponse data) =>
    json.encode(data.toJson());

class SiteSelectMediaDetailResponse {
  SiteSelectMediaDetailResponse({
    SiteSelectMediaDataItems? data,
    String? message,
    dynamic error,
    num? statusCode,
  }) {
    _data = data;
    _message = message;
    _error = error;
    _statusCode = statusCode;
  }

  SiteSelectMediaDetailResponse.fromJson(dynamic json) {
    _data = json['data'] != null
        ? SiteSelectMediaDataItems.fromJson(json['data'])
        : null;
    _message = json['message'];
    _error = json['error'];
    _statusCode = json['statusCode'];
  }
  SiteSelectMediaDataItems? _data;
  String? _message;
  dynamic _error;
  num? _statusCode;

  SiteSelectMediaDataItems? get data => _data;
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
