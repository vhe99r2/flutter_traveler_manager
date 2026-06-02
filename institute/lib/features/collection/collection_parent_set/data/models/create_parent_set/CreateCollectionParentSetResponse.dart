import 'package:tmo_institution/features/collection/collection_parent_set/data/models/CollectionParentSetListDataItem.dart';

import 'dart:convert';

CreateCollectionParentSetResponse createCollectionParentSetResponseFromJson(
        String str) =>
    CreateCollectionParentSetResponse.fromJson(json.decode(str));
String createCollectionParentSetResponseToJson(
        CreateCollectionParentSetResponse data) =>
    json.encode(data.toJson());

class CreateCollectionParentSetResponse {
  CreateCollectionParentSetResponse({
    ParentSetListDataItem? data,
    String? message,
    String? error,
    num? statusCode,
  }) {
    _data = data;
    _message = message;
    _error = error;
    _statusCode = statusCode;
  }

  CreateCollectionParentSetResponse.fromJson(dynamic json) {
    _data = json['data'] != null
        ? ParentSetListDataItem.fromJson(json['data'])
        : null;
    _message = json['message'];
    _error = json['error'];
    _statusCode = json['statusCode'];
  }
  ParentSetListDataItem? _data;
  String? _message;
  String? _error;
  num? _statusCode;

  ParentSetListDataItem? get data => _data;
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
