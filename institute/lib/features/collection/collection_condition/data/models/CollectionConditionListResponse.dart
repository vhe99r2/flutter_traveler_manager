import 'package:tmo_institution/features/collection/collection_condition/data/models/CollectionConditionData.dart';
import 'package:tmo_institution/features/collection/collection_sub_collection/data/models/Meta.dart';
import 'dart:convert';

CollectionConditionListResponse collectionConditionListResponseFromJson(
        String str) =>
    CollectionConditionListResponse.fromJson(json.decode(str));
String collectionConditionListResponseToJson(
        CollectionConditionListResponse data) =>
    json.encode(data.toJson());

class CollectionConditionListResponse {
  CollectionConditionListResponse(
      {CollectionConditionData? data,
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

  CollectionConditionListResponse.fromJson(dynamic json) {
    _data = json['data'] != null
        ? CollectionConditionData.fromJson(json['data'])
        : null;
    _message = json['message'];
    _error = json['error'];
    _statusCode = json['statusCode'];
  }
  CollectionConditionData? _data;
  String? _message;
  String? _error;
  num? _statusCode;
  Meta? _meta;

  CollectionConditionData? get data => _data;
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
