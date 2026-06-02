import 'dart:convert';
import 'package:tmo_institution/features/collection/collection_acquisition/data/models/CollectionAcquisitionData.dart';

CollectionAcquisitionResponse collectionAcquisitionResponseFromJson(
        String str) =>
    CollectionAcquisitionResponse.fromJson(json.decode(str));
String collectionAcquisitionResponseToJson(
        CollectionAcquisitionResponse data) =>
    json.encode(data.toJson());

class CollectionAcquisitionResponse {
  CollectionAcquisitionResponse({
    CollectionAcquisitionData? data,
    String? message,
    dynamic error,
    num? statusCode,
  }) {
    _data = data;
    _message = message;
    _error = error;
    _statusCode = statusCode;
  }

  CollectionAcquisitionResponse.fromJson(dynamic json) {
    _data = json['data'] != null
        ? CollectionAcquisitionData.fromJson(json['data'])
        : null;
    _message = json['message'];
    _error = json['error'];
    _statusCode = json['statusCode'];
  }
  CollectionAcquisitionData? _data;
  String? _message;
  dynamic _error;
  num? _statusCode;

  CollectionAcquisitionData? get data => _data;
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
