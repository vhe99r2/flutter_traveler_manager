import 'dart:convert';

import 'package:tmo_institution/features/collection/collection_location/data/models/CollectionLocationItems.dart';

CreateLocationResponse createSourceResponseFromJson(String str) =>
    CreateLocationResponse.fromJson(json.decode(str));
String createSourceResponseToJson(CreateLocationResponse data) =>
    json.encode(data.toJson());

class CreateLocationResponse {
  CreateLocationResponse({
    CollectionLocationItems? data,
    String? message,
    String? error,
    num? statusCode,
  }) {
    _data = data;
    _message = message;
    _error = error;
    _statusCode = statusCode;
  }

  CreateLocationResponse.fromJson(dynamic json) {
    _data = json['data'] != null
        ? CollectionLocationItems.fromJson(json['data'])
        : null;
    _message = json['message'];
    _error = json['error'];
    _statusCode = json['statusCode'];
  }
  CollectionLocationItems? _data;
  String? _message;
  String? _error;
  num? _statusCode;

  CollectionLocationItems? get data => _data;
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
