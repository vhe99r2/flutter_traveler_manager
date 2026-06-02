

import 'GetAvailablePurchaseOptionData.dart';

/// data : [{"is_standard_available":true,"is_short_available":false}]
/// message : "Available purchase options reterived successfully"
/// error : null
/// statusCode : 200

class GetAvailblePurchaseOptionsResponse {
  GetAvailblePurchaseOptionsResponse({
      Getavailablepurchaseoptiondata? data,
      String? message, 
      String? error,
      num? statusCode,}){
    _data = data;
    _message = message;
    _error = error;
    _statusCode = statusCode;
}

  GetAvailblePurchaseOptionsResponse.fromJson(dynamic json) {
    _data = json['data'] != null ? Getavailablepurchaseoptiondata.fromJson(json['data']) : null;
    _message = json['message'];
    _error = json['error'];
    _statusCode = json['statusCode'];
  }
  Getavailablepurchaseoptiondata? _data;
  String? _message;
  String? _error;
  num? _statusCode;
GetAvailblePurchaseOptionsResponse copyWith({  Getavailablepurchaseoptiondata? data,
  String? message,
  String? error,
  num? statusCode,
}) => GetAvailblePurchaseOptionsResponse(  data: data ?? _data,
  message: message ?? _message,
  error: error ?? _error,
  statusCode: statusCode ?? _statusCode,
);
  Getavailablepurchaseoptiondata? get data => _data;
  String? get message => _message;
  String? get error => _error;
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