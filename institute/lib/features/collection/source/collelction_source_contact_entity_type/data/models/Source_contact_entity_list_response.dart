import 'dart:convert';

import 'package:tmo_institution/features/collection/source/collelction_source_contact_entity_type/data/models/SourceContactEntityListData.dart';

SourceContactEntityListResponse SourceContactEntityListResponseFromJson(
        String str) =>
    SourceContactEntityListResponse.fromJson(json.decode(str));
String SourceContactEntityListResponseToJson(
        SourceContactEntityListResponse data) =>
    json.encode(data.toJson());

class SourceContactEntityListResponse {
  SourceContactEntityListResponse({
    SourceContactEntityListData? data,
    String? message,
    dynamic error,
    num? statusCode,
  }) {
    _data = data;
    _message = message;
    _error = error;
    _statusCode = statusCode;
  }

  SourceContactEntityListResponse.fromJson(dynamic json) {
    _data = json['data'] != null
        ? SourceContactEntityListData.fromJson(json['data'])
        : null;
    _message = json['message'];
    _error = json['error'];
    _statusCode = json['statusCode'];
  }
  SourceContactEntityListData? _data;
  String? _message;
  dynamic _error;
  num? _statusCode;

  SourceContactEntityListData? get data => _data;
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
