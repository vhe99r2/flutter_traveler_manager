import 'dart:convert';

import 'package:tmo/featuers/qr_code_scanner/data/models/QRCodeScanner/QRCodeScannerData.dart';

QRCodeScannerResponse connnectedTravelerResponseFromJson(String str) =>
    QRCodeScannerResponse.fromJson(json.decode(str));
String connnectedTravelerResponseToJson(QRCodeScannerResponse data) =>
    json.encode(data.toJson());

class QRCodeScannerResponse {
  QRCodeScannerResponse({
    QRCodeScannerData? data,
    String? message,
    dynamic error,
    num? statusCode,
  }) {
    _data = data;
    _message = message;
    _error = error;
    _statusCode = statusCode;
  }

  QRCodeScannerResponse.fromJson(dynamic json) {
    _data =
        json['data'] != null ? QRCodeScannerData.fromJson(json['data']) : null;
    _message = json['message'];
    _error = json['error'];
    _statusCode = json['statusCode'];
  }
  QRCodeScannerData? _data;
  String? _message;
  dynamic _error;
  num? _statusCode;

  QRCodeScannerData? get data => _data;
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
