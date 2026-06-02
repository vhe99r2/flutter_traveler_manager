
import 'dart:convert';
import 'SourceListData.dart';

SourceListResponse sourceListResponseFromJson(String str) => SourceListResponse.fromJson(json.decode(str));
String sourceListResponseToJson(SourceListResponse data) => json.encode(data.toJson());
class SourceListResponse {
  SourceListResponse({
    SourceListData? data,
      String? message, 
      dynamic error, 
      num? statusCode,}){
    _data = data;
    _message = message;
    _error = error;
    _statusCode = statusCode;
}

  SourceListResponse.fromJson(dynamic json) {
    _data = json['data'] != null ? SourceListData.fromJson(json['data']) : null;
    _message = json['message'];
    _error = json['error'];
    _statusCode = json['statusCode'];
  }
  SourceListData? _data;
  String? _message;
  dynamic _error;
  num? _statusCode;

  SourceListData? get data => _data;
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