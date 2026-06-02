import 'dart:convert';
import 'SubCollectionListData.dart';

SubCollectionListResponse subCollectionListResponseFromJson(String str) => SubCollectionListResponse.fromJson(json.decode(str));
String subCollectionListResponseToJson(SubCollectionListResponse data) => json.encode(data.toJson());
class SubCollectionListResponse {
  SubCollectionListResponse({
    SubCollectionListData? data,
      String? message, 
      dynamic error, 
      num? statusCode,}){
    _data = data;
    _message = message;
    _error = error;
    _statusCode = statusCode;
}

  SubCollectionListResponse.fromJson(dynamic json) {
    _data = json['data'] != null ? SubCollectionListData.fromJson(json['data']) : null;
    _message = json['message'];
    _error = json['error'];
    _statusCode = json['statusCode'];
  }
  SubCollectionListData? _data;
  String? _message;
  dynamic _error;
  num? _statusCode;

  SubCollectionListData? get data => _data;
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