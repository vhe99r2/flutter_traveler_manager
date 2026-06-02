import 'dart:convert';

import 'package:tmo_institution/features/collection/source/collelction_source_contact/data/models/SourceContactDataItems.dart';

UpdateSourceContactResponse updateSourceContactResponseFromJson(String str) =>
    UpdateSourceContactResponse.fromJson(json.decode(str));
String updateSourceContactResponseToJson(UpdateSourceContactResponse data) =>
    json.encode(data.toJson());

class UpdateSourceContactResponse {
  UpdateSourceContactResponse({
    SourceContactDataItems? data,
    String? message,
    String? error,
    num? statusCode,
  }) {
    _data = data;
    _message = message;
    _error = error;
    _statusCode = statusCode;
  }

  UpdateSourceContactResponse.fromJson(dynamic json) {
    _data = json['data'] != null
        ? SourceContactDataItems.fromJson(json['data'])
        : null;
    _message = json['message'];
    _error = json['error'];
    _statusCode = json['statusCode'];
  }
  SourceContactDataItems? _data;
  String? _message;
  String? _error;
  num? _statusCode;

  SourceContactDataItems? get data => _data;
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
