import 'dart:convert';

import 'package:tmo_institution/features/collection/source/collelction_source/data/models/SourceDataItems.dart';

UpdateSourceResponse updateSourceResponseFromJson(String str) =>
    UpdateSourceResponse.fromJson(json.decode(str));
String updateSourceResponseToJson(UpdateSourceResponse data) =>
    json.encode(data.toJson());

class UpdateSourceResponse {
  UpdateSourceResponse({
    SourceDataItems? data,
    String? message,
    String? error,
    num? statusCode,
  }) {
    _data = data;
    _message = message;
    _error = error;
    _statusCode = statusCode;
  }

  UpdateSourceResponse.fromJson(dynamic json) {
    _data =
        json['data'] != null ? SourceDataItems.fromJson(json['data']) : null;
    _message = json['message'];
    _error = json['error'];
    _statusCode = json['statusCode'];
  }
  SourceDataItems? _data;
  String? _message;
  String? _error;
  num? _statusCode;

  SourceDataItems? get data => _data;
  String? get message => _message;
  String? get error => _error;
  num? get statusCode => _statusCode;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['data'] = _data;
    map['message'] = _message;
    map['error'] = _error;
    map['statusCode'] = _statusCode;
    return map;
  }
}
