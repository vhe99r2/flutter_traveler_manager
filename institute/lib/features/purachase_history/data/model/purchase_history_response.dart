

import 'package:tmo_institution/features/purachase_history/data/model/purchase_history_data.dart';

class PurchaseHistoryResponse {
  PurchaseHistoryResponse({
    PurchaseHistoryData? data,
      String? message, 
      dynamic error, 
      num? statusCode,}){
    _data = data;
    _message = message;
    _error = error;
    _statusCode = statusCode;
}

  PurchaseHistoryResponse.fromJson(dynamic json) {
    _data = json['data'] != null ? PurchaseHistoryData.fromJson(json['data']) : null;
    _message = json['message'];
    _error = json['error'];
    _statusCode = json['statusCode'];
  }
  PurchaseHistoryData? _data;
  String? _message;
  dynamic _error;
  num? _statusCode;
PurchaseHistoryResponse copyWith({  PurchaseHistoryData? data,
  String? message,
  dynamic error,
  num? statusCode,
}) => PurchaseHistoryResponse(  data: data ?? _data,
  message: message ?? _message,
  error: error ?? _error,
  statusCode: statusCode ?? _statusCode,
);
  PurchaseHistoryData? get data => _data;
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