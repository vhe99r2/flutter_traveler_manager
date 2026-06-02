import 'package:tmo_institution/features/collection/collection_item_type/data/models/CollectionItemTypeData.dart';
import 'package:tmo_institution/features/collection/collection_sub_collection/data/models/Meta.dart';
import 'dart:convert';

CollectionItemTypeListResponse collectionItemTypeListResponseFromJson(
        String str) =>
    CollectionItemTypeListResponse.fromJson(json.decode(str));
String collectionItemTypeListResponseToJson(
        CollectionItemTypeListResponse data) =>
    json.encode(data.toJson());

class CollectionItemTypeListResponse {
  CollectionItemTypeListResponse(
      {CollectionItemTypeData? data,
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

  CollectionItemTypeListResponse.fromJson(dynamic json) {
    _data = json['data'] != null
        ? CollectionItemTypeData.fromJson(json['data'])
        : null;
    _message = json['message'];
    _error = json['error'];
    _statusCode = json['statusCode'];
  }
  CollectionItemTypeData? _data;
  String? _message;
  String? _error;
  num? _statusCode;
  Meta? _meta;

  CollectionItemTypeData? get data => _data;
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
