import '../TmoSiteDataItems.dart';
import 'Data.dart';
import 'dart:convert';

PauseResponse pauseResponseFromJson(String str) => PauseResponse.fromJson(json.decode(str));
String pauseResponseToJson(PauseResponse data) => json.encode(data.toJson());
class PauseResponse {
  PauseResponse({
    TmoSiteDataItems? data,
      String? message, 
      dynamic error, 
      num? statusCode,}){
    _data = data;
    _message = message;
    _error = error;
    _statusCode = statusCode;
}


  PauseResponse.fromJson(dynamic json) {
    _data = json['data'] != null ? TmoSiteDataItems.fromJson(json['data']) : null;
    _message = json['message'];
    _error = json['error'];
    _statusCode = json['statusCode'];
  }
  TmoSiteDataItems? _data;
  String? _message;
  dynamic _error;
  num? _statusCode;

  TmoSiteDataItems? get data => _data;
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