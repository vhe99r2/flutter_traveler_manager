import 'dart:convert';
import '../../../../collection_item/data/models/CollectionDataItems.dart';

CollectionDetailResponse collectionDetailResponseFromJson(String str) =>
    CollectionDetailResponse.fromJson(json.decode(str));
String collectionDetailResponseToJson(CollectionDetailResponse data) =>
    json.encode(data.toJson());

class CollectionDetailResponse {
  CollectionDetailResponse({
    CollectionDataItems? data,
    String? message,
    dynamic error,
    num? statusCode,
  }) {
    _data = data;
    _message = message;
    _error = error;
    _statusCode = statusCode;
  }

  CollectionDetailResponse.fromJson(dynamic json) {
    _data = json['data'] != null
        ? CollectionDataItems.fromJson(json['data'])
        : null;
    _message = json['message'];
    _error = json['error'];
    _statusCode = json['statusCode'];
  }
  CollectionDataItems? _data;
  String? _message;
  dynamic _error;
  num? _statusCode;

  CollectionDataItems? get data => _data;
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
