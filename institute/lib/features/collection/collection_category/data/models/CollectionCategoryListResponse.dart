import 'package:tmo_institution/features/collection/collection_sub_collection/data/models/Meta.dart';

import 'CollectionCategoryData.dart';
import 'dart:convert';

CollectionCategoryListResponse collectionCategoryListResponseFromJson(
        String str) =>
    CollectionCategoryListResponse.fromJson(json.decode(str));
String collectionCategoryListResponseToJson(
        CollectionCategoryListResponse data) =>
    json.encode(data.toJson());

class CollectionCategoryListResponse {
  CollectionCategoryListResponse(
      {CollectionCategoryData? data,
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

  CollectionCategoryListResponse.fromJson(dynamic json) {
    _data = json['data'] != null
        ? CollectionCategoryData.fromJson(json['data'])
        : null;
    _message = json['message'];
    _error = json['error'];
    _statusCode = json['statusCode'];
  }
  CollectionCategoryData? _data;
  String? _message;
  String? _error;
  num? _statusCode;
  Meta? _meta;

  CollectionCategoryData? get data => _data;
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
    map['meta'] = _meta;
    return map;
  }
}
