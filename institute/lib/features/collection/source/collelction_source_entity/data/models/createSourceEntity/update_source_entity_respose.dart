import 'dart:convert';

import 'package:tmo_institution/features/collection/source/collelction_source_entity/data/models/SourceEntityDataItems.dart';

UpdateSourceEntityResponse updateSourceEntityResponseFromJson(String str) =>
    UpdateSourceEntityResponse.fromJson(json.decode(str));
String updateSourceEntityResponseToJson(UpdateSourceEntityResponse data) =>
    json.encode(data.toJson());

class UpdateSourceEntityResponse {
  UpdateSourceEntityResponse({
    SourceEntityDataItems? data,
    String? message,
    String? error,
    num? statusCode,
  }) {
    _data = data;
    _message = message;
    _error = error;
    _statusCode = statusCode;
  }

  UpdateSourceEntityResponse.fromJson(dynamic json) {
    _data = json['data'] != null
        ? SourceEntityDataItems.fromJson(json['data'])
        : null;
    _message = json['message'];
    _error = json['error'];
    _statusCode = json['statusCode'];
  }
  SourceEntityDataItems? _data;
  String? _message;
  String? _error;
  num? _statusCode;

  SourceEntityDataItems? get data => _data;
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
