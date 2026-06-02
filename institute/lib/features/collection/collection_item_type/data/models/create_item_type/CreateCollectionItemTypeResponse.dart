import 'dart:convert';

import 'package:tmo_institution/features/collection/collection_item_type/data/models/CollectionItemTypeListDataItem.dart';

CreateCollectionItemTypeResponse createCollectionItemTypeResponseFromJson(
        String str) =>
    CreateCollectionItemTypeResponse.fromJson(json.decode(str));
String createCollectionItemTypeResponseToJson(
        CreateCollectionItemTypeResponse data) =>
    json.encode(data.toJson());

class CreateCollectionItemTypeResponse {
  CreateCollectionItemTypeResponse({
    CollectionItemTypeListDataItem? data,
    String? message,
    String? error,
    num? statusCode,
  }) {
    _data = data;
    _message = message;
    _error = error;
    _statusCode = statusCode;
  }

  CreateCollectionItemTypeResponse.fromJson(dynamic json) {
    _data = json['data'] != null
        ? CollectionItemTypeListDataItem.fromJson(json['data'])
        : null;
    _message = json['message'];
    _error = json['error'];
    _statusCode = json['statusCode'];
  }
  CollectionItemTypeListDataItem? _data;
  String? _message;
  String? _error;
  num? _statusCode;

  CollectionItemTypeListDataItem? get data => _data;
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
