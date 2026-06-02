import 'dart:convert';
import 'SourceEntityListData.dart';

SourceEntityListResponse SourceEntityListResponseFromJson(String str) =>
    SourceEntityListResponse.fromJson(json.decode(str));
String SourceEntityListResponseToJson(SourceEntityListResponse data) =>
    json.encode(data.toJson());

class SourceEntityListResponse {
  SourceEntityListResponse({
    SourceEntityListData? data,
    String? message,
    dynamic error,
    num? statusCode,
  }) {
    _data = data;
    _message = message;
    _error = error;
    _statusCode = statusCode;
  }

  SourceEntityListResponse.fromJson(dynamic json) {
    _data = json['data'] != null
        ? SourceEntityListData.fromJson(json['data'])
        : null;
    _message = json['message'];
    _error = json['error'];
    _statusCode = json['statusCode'];
  }
  SourceEntityListData? _data;
  String? _message;
  dynamic _error;
  num? _statusCode;

  SourceEntityListData? get data => _data;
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
