import '../CollectionData.dart';
import 'dart:convert';

CollectionNeResponse collectionNeResponseFromJson(String str) => CollectionNeResponse.fromJson(json.decode(str));
String collectionNeResponseToJson(CollectionNeResponse data) => json.encode(data.toJson());
class CollectionNeResponse {
  CollectionNeResponse({
    CollectionData? data,
      String? message, 
      dynamic error, 
      num? statusCode,}){
    _data = data;
    _message = message;
    _error = error;
    _statusCode = statusCode;
}

  CollectionNeResponse.fromJson(dynamic json) {
    _data = json['data'] != null ? CollectionData.fromJson(json['data']) : null;
    _message = json['message'];
    _error = json['error'];
    _statusCode = json['statusCode'];
  }
  CollectionData? _data;
  String? _message;
  dynamic _error;
  num? _statusCode;

  CollectionData? get data => _data;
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