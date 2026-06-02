
import 'dart:convert';

import 'CreateBarcodeData.dart';

CreateBarcodeResponse createBarcodeResponseFromJson(String str) => CreateBarcodeResponse.fromJson(json.decode(str));
String createBarcodeResponseToJson(CreateBarcodeResponse data) => json.encode(data.toJson());
class CreateBarcodeResponse {
  CreateBarcodeResponse({
    CreateBarcodeData? data,
      String? message, 
      dynamic error, 
      num? statusCode,}){
    _data = data;
    _message = message;
    _error = error;
    _statusCode = statusCode;
}

  CreateBarcodeResponse.fromJson(dynamic json) {
    _data = json['data'] != null ? CreateBarcodeData.fromJson(json['data']) : null;
    _message = json['message'];
    _error = json['error'];
    _statusCode = json['statusCode'];
  }
  CreateBarcodeData? _data;
  String? _message;
  dynamic _error;
  num? _statusCode;

  CreateBarcodeData? get data => _data;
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