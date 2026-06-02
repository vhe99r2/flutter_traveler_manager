import 'package:tmo_institution/features/collection/collection_sub_collection/data/models/Meta.dart';
import 'dart:convert';

CollectionBarcodeListResponse collectionBarcodeListResponseFromJson(
        String str) =>
    CollectionBarcodeListResponse.fromJson(json.decode(str));
String collectionBarcodeListResponseToJson(
        CollectionBarcodeListResponse data) =>
    json.encode(data.toJson());

class CollectionBarcodeListResponse {
  CollectionBarcodeListResponse(
      {String? data,
      String? message,
      String? error,
      num? statusCode,
      Meta? meta}) {
    _data = data;
    _message = message;
    _error = error;
    _statusCode = statusCode;
    _meta = meta;
  }

  CollectionBarcodeListResponse.fromJson(dynamic json) {
    _data = json['data'];
    _message = json['message'];
    _error = json['error'];
    _statusCode = json['statusCode'];
  }
  String? _data;
  String? _message;
  String? _error;
  num? _statusCode;
  Meta? _meta;

  String? get data => _data;
  String? get message => _message;
  String? get error => _error;
  num? get statusCode => _statusCode;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['data'] = _data;
    map['message'] = _message;
    map['error'] = _error;
    map['statusCode'] = _statusCode;
    map['meta'] = _meta;
    return map;
  }
}
