import 'dart:convert';

CreateCollectionBarcodeResponse createCollectionBarcodeResponseFromJson(
        String str) =>
    CreateCollectionBarcodeResponse.fromJson(json.decode(str));
String createCollectionBarcodeResponseToJson(
        CreateCollectionBarcodeResponse data) =>
    json.encode(data.toJson());

class CreateCollectionBarcodeResponse {
  CreateCollectionBarcodeResponse({
    String? data,
    String? message,
    String? error,
    num? statusCode,
  }) {
    _data = data;
    _message = message;
    _error = error;
    _statusCode = statusCode;
  }

  CreateCollectionBarcodeResponse.fromJson(dynamic json) {
    _data = json['data'];
    _message = json['message'];
    _error = json['error'];
    _statusCode = json['statusCode'];
  }
  String? _data;
  String? _message;
  String? _error;
  num? _statusCode;

  String? get data => _data;
  String? get message => _message;
  String? get error => _error;
  num? get statusCode => _statusCode;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['data'] = _data;
    map['message'] = _message;
    map['error'] = _error;
    map['statusCode'] = _statusCode;
    return map;
  }
}
