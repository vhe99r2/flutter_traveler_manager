import 'dart:convert';
import 'package:tmo_institution/features/collection/source/collelction_source_contact/data/models/SourceContactListData.dart';

SourceContactListResponse SourceContactListResponseFromJson(String str) =>
    SourceContactListResponse.fromJson(json.decode(str));
String SourceContactListResponseToJson(SourceContactListResponse data) =>
    json.encode(data.toJson());

class SourceContactListResponse {
  SourceContactListResponse({
    SourceContactListData? data,
    String? message,
    dynamic error,
    num? statusCode,
  }) {
    _data = data;
    _message = message;
    _error = error;
    _statusCode = statusCode;
  }

  SourceContactListResponse.fromJson(dynamic json) {
    _data = json['data'] != null
        ? SourceContactListData.fromJson(json['data'])
        : null;
    _message = json['message'];
    _error = json['error'];
    _statusCode = json['statusCode'];
  }
  SourceContactListData? _data;
  String? _message;
  dynamic _error;
  num? _statusCode;

  SourceContactListData? get data => _data;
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
