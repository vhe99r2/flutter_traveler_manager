import 'package:tmo_institution/features/collection/collection_condition/data/models/ConditionListDataItem.dart';
import 'dart:convert';

CreateCollectionConditionResponse createCollectionConditionResponseFromJson(
        String str) =>
    CreateCollectionConditionResponse.fromJson(json.decode(str));
String createCollectionConditionResponseToJson(
        CreateCollectionConditionResponse data) =>
    json.encode(data.toJson());

class CreateCollectionConditionResponse {
  CreateCollectionConditionResponse({
    ConditionListDataItem? data,
    String? message,
    String? error,
    num? statusCode,
  }) {
    _data = data;
    _message = message;
    _error = error;
    _statusCode = statusCode;
  }

  CreateCollectionConditionResponse.fromJson(dynamic json) {
    _data = json['data'] != null
        ? ConditionListDataItem.fromJson(json['data'])
        : null;
    _message = json['message'];
    _error = json['error'];
    _statusCode = json['statusCode'];
  }
  ConditionListDataItem? _data;
  String? _message;
  String? _error;
  num? _statusCode;

  ConditionListDataItem? get data => _data;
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
