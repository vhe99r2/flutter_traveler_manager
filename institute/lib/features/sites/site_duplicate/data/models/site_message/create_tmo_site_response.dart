import 'dart:convert';

import 'package:tmo_institution/features/sites/site_duplicate/data/models/site_message/site_message_dataItems.dart';

CreateTmoSiteDuplicateResponse createTmoSiteDuplicateResponseFromJson(
        String str) =>
    CreateTmoSiteDuplicateResponse.fromJson(json.decode(str));
String createTmoSiteDuplicateResponseToJson(
        CreateTmoSiteDuplicateResponse data) =>
    json.encode(data.toJson());

class CreateTmoSiteDuplicateResponse {
  CreateTmoSiteDuplicateResponse({
    SiteDuplicateDataItems? data,
    String? message,
    dynamic error,
    num? statusCode,
  }) {
    _data = data;
    _message = message;
    _error = error;
    _statusCode = statusCode;
  }

  CreateTmoSiteDuplicateResponse.fromJson(dynamic json) {
    _data = json['data'] != null
        ? SiteDuplicateDataItems.fromJson(json['data'])
        : null;
    _message = json['message'];
    _error = json['error'];
    _statusCode = json['statusCode'];
  }
  SiteDuplicateDataItems? _data;
  String? _message;
  dynamic _error;
  num? _statusCode;

  SiteDuplicateDataItems? get data => _data;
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
