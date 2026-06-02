import 'dart:convert';

import 'package:tmo_institution/features/collection/collection_move_this_item/data/models/CollectionMoveThisItemDataItems.dart';

CreateCollectionMoveThisItemResponse
    createCollectionMoveThisItemResponseFromJson(String str) =>
        CreateCollectionMoveThisItemResponse.fromJson(json.decode(str));
String createCollectionMoveThisItemResponseToJson(
        CreateCollectionMoveThisItemResponse data) =>
    json.encode(data.toJson());

class CreateCollectionMoveThisItemResponse {
  CreateCollectionMoveThisItemResponse({
    CollectionMoveThisItemDataItems? data,
    String? message,
    String? error,
    num? statusCode,
  }) {
    _data = data;
    _message = message;
    _error = error;
    _statusCode = statusCode;
  }

  CreateCollectionMoveThisItemResponse.fromJson(dynamic json) {
    _data = json['data'] != null
        ? CollectionMoveThisItemDataItems.fromJson(json['data'])
        : null;
    _message = json['message'];
    _error = json['error'];
    _statusCode = json['statusCode'];
  }
  CollectionMoveThisItemDataItems? _data;
  String? _message;
  String? _error;
  num? _statusCode;

  CollectionMoveThisItemDataItems? get data => _data;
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
