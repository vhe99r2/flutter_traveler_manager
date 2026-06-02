import 'dart:convert';
import 'package:tmo_institution/features/sites/site_edit_image_details/data/models/site_message/site_edit_image_details_dataItems.dart';

SiteEditImageDetailsDetailResponse SiteEditImageDetailsDetailResponseFromJson(
        String str) =>
    SiteEditImageDetailsDetailResponse.fromJson(json.decode(str));
String SiteEditImageDetailsDetailResponseToJson(
        SiteEditImageDetailsDetailResponse data) =>
    json.encode(data.toJson());

class SiteEditImageDetailsDetailResponse {
  SiteEditImageDetailsDetailResponse({
    SiteEditImageDetailsDataItems? data,
    String? message,
    dynamic error,
    num? statusCode,
  }) {
    _data = data;
    _message = message;
    _error = error;
    _statusCode = statusCode;
  }

  SiteEditImageDetailsDetailResponse.fromJson(dynamic json) {
    _data = json['data'] != null
        ? SiteEditImageDetailsDataItems.fromJson(json['data'])
        : null;
    _message = json['message'];
    _error = json['error'];
    _statusCode = json['statusCode'];
  }
  SiteEditImageDetailsDataItems? _data;
  String? _message;
  dynamic _error;
  num? _statusCode;

  SiteEditImageDetailsDataItems? get data => _data;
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
