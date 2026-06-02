import '../CollectionOwnerDataItems.dart';
import 'dart:convert';

CreateCollectionOwnerResponse createCollectionOwnerResponseFromJson(
        String str) =>
    CreateCollectionOwnerResponse.fromJson(json.decode(str));
String createCollectionOwnerResponseToJson(
        CreateCollectionOwnerResponse data) =>
    json.encode(data.toJson());

class CreateCollectionOwnerResponse {
  CreateCollectionOwnerResponse({
    CollectionOwnerDataItems? data,
    String? message,
    String? error,
    num? statusCode,
  }) {
    _data = data;
    _message = message;
    _error = error;
    _statusCode = statusCode;
  }

  CreateCollectionOwnerResponse.fromJson(dynamic json) {
    _data = json['data'] != null
        ? CollectionOwnerDataItems.fromJson(json['data'])
        : null;
    _message = json['message'];
    _error = json['error'];
    _statusCode = json['statusCode'];
  }
  CollectionOwnerDataItems? _data;
  String? _message;
  String? _error;
  num? _statusCode;

  CollectionOwnerDataItems? get data => _data;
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
