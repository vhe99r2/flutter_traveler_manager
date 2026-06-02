import 'CollectionSizeData.dart';
import 'dart:convert';

CollectionSizeResponse collectionSizeResponseFromJson(String str) => CollectionSizeResponse.fromJson(json.decode(str));
String collectionSizeResponseToJson(CollectionSizeResponse data) => json.encode(data.toJson());
class CollectionSizeResponse {
  CollectionSizeResponse({
    CollectionSizeData? data,
      String? message, 
      dynamic error, 
      num? statusCode,}){
    _data = data;
    _message = message;
    _error = error;
    _statusCode = statusCode;
}

  CollectionSizeResponse.fromJson(dynamic json) {
    _data = json['data'] != null ? CollectionSizeData.fromJson(json['data']) : null;
    _message = json['message'];
    _error = json['error'];
    _statusCode = json['statusCode'];
  }
  CollectionSizeData? _data;
  String? _message;
  dynamic _error;
  num? _statusCode;

  CollectionSizeData? get data => _data;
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