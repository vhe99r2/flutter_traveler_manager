import 'CreateCategoryData.dart';
import 'dart:convert';

CreateCollectionCategoryResponse createCollectionCategoryResponseFromJson(
        String str) =>
    CreateCollectionCategoryResponse.fromJson(json.decode(str));
String createCollectionCategoryResponseToJson(
        CreateCollectionCategoryResponse data) =>
    json.encode(data.toJson());

class CreateCollectionCategoryResponse {
  CreateCollectionCategoryResponse({
    CreateCategoryData? data,
    String? message,
    String? error,
    num? statusCode,
  }) {
    _data = data;
    _message = message;
    _error = error;
    _statusCode = statusCode;
  }

  CreateCollectionCategoryResponse.fromJson(dynamic json) {
    _data =
        json['data'] != null ? CreateCategoryData.fromJson(json['data']) : null;
    _message = json['message'];
    _error = json['error'];
    _statusCode = json['statusCode'];
  }
  CreateCategoryData? _data;
  String? _message;
  String? _error;
  num? _statusCode;

  CreateCategoryData? get data => _data;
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
