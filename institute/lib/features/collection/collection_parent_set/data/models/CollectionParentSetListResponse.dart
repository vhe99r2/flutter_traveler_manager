import 'package:tmo_institution/features/collection/collection_parent_set/data/models/CollectionParentSetData.dart';
import 'package:tmo_institution/features/collection/collection_sub_collection/data/models/Meta.dart';
import 'dart:convert';

CollectionParentSetListResponse collectionParentSetListResponseFromJson(
        String str) =>
    CollectionParentSetListResponse.fromJson(json.decode(str));
String collectionParentSetListResponseToJson(
        CollectionParentSetListResponse data) =>
    json.encode(data.toJson());

class CollectionParentSetListResponse {
  CollectionParentSetListResponse(
      {CollectionParentSetData? data,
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

  CollectionParentSetListResponse.fromJson(dynamic json) {
    _data = json['data'] != null
        ? CollectionParentSetData.fromJson(json['data'])
        : null;
    _message = json['message'];
    _error = json['error'];
    _statusCode = json['statusCode'];
  }
  CollectionParentSetData? _data;
  String? _message;
  String? _error;
  num? _statusCode;
  Meta? _meta;

  CollectionParentSetData? get data => _data;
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
