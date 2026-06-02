import 'dart:convert';

import 'package:tmo_institution/features/sites/site_media_items/data/models/site_media_items/Site_media_items_dataItems.dart';

SiteMediaItemsDetailResponse SiteMediaItemsDetailResponseFromJson(String str) =>
    SiteMediaItemsDetailResponse.fromJson(json.decode(str));
String SiteMediaItemsDetailResponseToJson(SiteMediaItemsDetailResponse data) =>
    json.encode(data.toJson());

class SiteMediaItemsDetailResponse {
  SiteMediaItemsDetailResponse({
    SiteMediaItemsDataItems? data,
    String? message,
    dynamic error,
    num? statusCode,
  }) {
    _data = data;
    _message = message;
    _error = error;
    _statusCode = statusCode;
  }

  SiteMediaItemsDetailResponse.fromJson(dynamic json) {
    _data = json['data'] != null
        ? SiteMediaItemsDataItems.fromJson(json['data'])
        : null;
    _message = json['message'];
    _error = json['error'];
    _statusCode = json['statusCode'];
  }
  SiteMediaItemsDataItems? _data;
  String? _message;
  dynamic _error;
  num? _statusCode;

  SiteMediaItemsDataItems? get data => _data;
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
