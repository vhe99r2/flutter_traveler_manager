import 'dart:convert';

import 'package:tmo_institution/features/collection/collection_movement_history/data/models/CollectionMovementHistoryDataItems.dart';

CreateCollectionMovementHistoryResponse
    createCollectionMovementHistoryResponseFromJson(String str) =>
        CreateCollectionMovementHistoryResponse.fromJson(json.decode(str));
String createCollectionMovementHistoryResponseToJson(
        CreateCollectionMovementHistoryResponse data) =>
    json.encode(data.toJson());

class CreateCollectionMovementHistoryResponse {
  CreateCollectionMovementHistoryResponse({
    CollectionMovementHistoryDataItems? data,
    String? message,
    String? error,
    num? statusCode,
  }) {
    _data = data;
    _message = message;
    _error = error;
    _statusCode = statusCode;
  }

  CreateCollectionMovementHistoryResponse.fromJson(dynamic json) {
    _data = json['data'] != null
        ? CollectionMovementHistoryDataItems.fromJson(json['data'])
        : null;
    _message = json['message'];
    _error = json['error'];
    _statusCode = json['statusCode'];
  }
  CollectionMovementHistoryDataItems? _data;
  String? _message;
  String? _error;
  num? _statusCode;

  CollectionMovementHistoryDataItems? get data => _data;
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
