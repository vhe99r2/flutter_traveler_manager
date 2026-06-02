import 'dart:convert';

import 'package:tmo_institution/features/collection/source/collelction_source_contact_entity_type/data/models/SourceContactEntityDataItems.dart';

UpdateSourceContactEntityResponse updateSourceContactEntityResponseFromJson(
        String str) =>
    UpdateSourceContactEntityResponse.fromJson(json.decode(str));
String updateSourceContactEntityResponseToJson(
        UpdateSourceContactEntityResponse data) =>
    json.encode(data.toJson());

class UpdateSourceContactEntityResponse {
  UpdateSourceContactEntityResponse({
    SourceContactEntityDataItems? data,
    String? message,
    String? error,
    num? statusCode,
  }) {
    _data = data;
    _message = message;
    _error = error;
    _statusCode = statusCode;
  }

  UpdateSourceContactEntityResponse.fromJson(dynamic json) {
    _data = json['data'] != null
        ? SourceContactEntityDataItems.fromJson(json['data'])
        : null;
    _message = json['message'];
    _error = json['error'];
    _statusCode = json['statusCode'];
  }
  SourceContactEntityDataItems? _data;
  String? _message;
  String? _error;
  num? _statusCode;

  SourceContactEntityDataItems? get data => _data;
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
