import 'dart:convert';

import 'package:tmo_institution/features/sites/site_create/data/models/CreateSiteParams.dart';

SiteCreateDetailResponse SiteCreateDetailResponseFromJson(String str) =>
    SiteCreateDetailResponse.fromJson(json.decode(str));
String SiteCreateDetailResponseToJson(SiteCreateDetailResponse data) =>
    json.encode(data.toJson());

class SiteCreateDetailResponse {
  SiteCreateDetailResponse({
    CreateSiteParams? data,
    String? message,
    dynamic error,
    num? statusCode,
  }) {
    _data = data;
    _message = message;
    _error = error;
    _statusCode = statusCode;
  }

  SiteCreateDetailResponse.fromJson(dynamic json) {
    _data =
        json['data'] != null ? CreateSiteParams.fromJson(json['data']) : null;
    _message = json['message'];
    _error = json['error'];
    _statusCode = json['statusCode'];
  }
  CreateSiteParams? _data;
  String? _message;
  dynamic _error;
  num? _statusCode;

  CreateSiteParams? get data => _data;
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
