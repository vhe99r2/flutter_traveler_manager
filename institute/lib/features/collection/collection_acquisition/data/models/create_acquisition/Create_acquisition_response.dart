import 'dart:convert';

import 'package:tmo_institution/features/collection/collection_acquisition/data/models/CollectionAcquisitionDataItems.dart';

CreateCollectionAcquisitionResponse createCollectionAcquisitionResponseFromJson(
        String str) =>
    CreateCollectionAcquisitionResponse.fromJson(json.decode(str));
String createCollectionAcquisitionResponseToJson(
        CreateCollectionAcquisitionResponse data) =>
    json.encode(data.toJson());

class CreateCollectionAcquisitionResponse {
  CreateCollectionAcquisitionResponse({
    CollectionAcquisitionDataItems? data,
    String? message,
    String? error,
    num? statusCode,
  }) {
    _data = data;
    _message = message;
    _error = error;
    _statusCode = statusCode;
  }

  CreateCollectionAcquisitionResponse.fromJson(dynamic json) {
    _data = json['data'] != null
        ? CollectionAcquisitionDataItems.fromJson(json['data'])
        : null;
    _message = json['message'];
    _error = json['error'];
    _statusCode = json['statusCode'];
  }
  CollectionAcquisitionDataItems? _data;
  String? _message;
  String? _error;
  num? _statusCode;

  CollectionAcquisitionDataItems? get data => _data;
  String? get message => _message;
  String? get error => _error;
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
