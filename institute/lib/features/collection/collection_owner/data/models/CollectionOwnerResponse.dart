import 'dart:convert';

import 'CollectionOwnerData.dart';

CollectionOwnerResponse collectionOwnerResponseFromJson(String str) =>
    CollectionOwnerResponse.fromJson(json.decode(str));
String collectionOwnerResponseToJson(CollectionOwnerResponse data) =>
    json.encode(data.toJson());

class CollectionOwnerResponse {
  CollectionOwnerResponse({
    CollectionOwnerData? data,
    String? message,
    dynamic error,
    num? statusCode,
  }) {
    _data = data;
    _message = message;
    _error = error;
    _statusCode = statusCode;
  }

  CollectionOwnerResponse.fromJson(dynamic json) {
    _data = json['data'] != null
        ? CollectionOwnerData.fromJson(json['data'])
        : null;
    _message = json['message'];
    _error = json['error'];
    _statusCode = json['statusCode'];
  }
  CollectionOwnerData? _data;
  String? _message;
  dynamic _error;
  num? _statusCode;

  CollectionOwnerData? get data => _data;
  String? get message => _message;
  dynamic get error => _error;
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
