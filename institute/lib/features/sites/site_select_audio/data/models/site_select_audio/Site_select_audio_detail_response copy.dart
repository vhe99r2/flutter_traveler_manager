import 'dart:convert';

import 'package:tmo_institution/features/sites/site_select_audio/data/models/site_select_audio/Site_select_audio_dataItems.dart';

SiteSelectAudioDetailResponse SiteSelectAudioDetailResponseFromJson(
        String str) =>
    SiteSelectAudioDetailResponse.fromJson(json.decode(str));
String SiteSelectAudioDetailResponseToJson(
        SiteSelectAudioDetailResponse data) =>
    json.encode(data.toJson());

class SiteSelectAudioDetailResponse {
  SiteSelectAudioDetailResponse({
    SiteSelectAudioDataItems? data,
    String? message,
    dynamic error,
    num? statusCode,
  }) {
    _data = data;
    _message = message;
    _error = error;
    _statusCode = statusCode;
  }

  SiteSelectAudioDetailResponse.fromJson(dynamic json) {
    _data = json['data'] != null
        ? SiteSelectAudioDataItems.fromJson(json['data'])
        : null;
    _message = json['message'];
    _error = json['error'];
    _statusCode = json['statusCode'];
  }
  SiteSelectAudioDataItems? _data;
  String? _message;
  dynamic _error;
  num? _statusCode;

  SiteSelectAudioDataItems? get data => _data;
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
