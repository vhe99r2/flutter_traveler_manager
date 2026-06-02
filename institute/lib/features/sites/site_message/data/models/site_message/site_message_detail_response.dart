import 'dart:convert';
import 'package:tmo_institution/features/sites/site_message/data/models/site_message/site_message_dataItems.dart';

SiteMessageDetailResponse SiteMessageDetailResponseFromJson(String str) =>
    SiteMessageDetailResponse.fromJson(json.decode(str));
String SiteMessageDetailResponseToJson(SiteMessageDetailResponse data) =>
    json.encode(data.toJson());

class SiteMessageDetailResponse {
  SiteMessageDetailResponse({
    SiteMessageDataItems? data,
    String? message,
    dynamic error,
    num? statusCode,
  }) {
    _data = data;
    _message = message;
    _error = error;
    _statusCode = statusCode;
  }

  SiteMessageDetailResponse.fromJson(dynamic json) {
    _data = json['data'] != null
        ? SiteMessageDataItems.fromJson(json['data'])
        : null;
    _message = json['message'];
    _error = json['error'];
    _statusCode = json['statusCode'];
  }
  SiteMessageDataItems? _data;
  String? _message;
  dynamic _error;
  num? _statusCode;

  SiteMessageDataItems? get data => _data;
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
