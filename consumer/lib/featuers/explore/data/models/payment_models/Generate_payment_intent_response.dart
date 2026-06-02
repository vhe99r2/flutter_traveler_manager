import 'GeneratePaymentData.dart';

/// data : {"client_secret":"pi_3Qz6hCAiDbqGWPWk01Z0kwsw_secret_oGwgUv3vg5Y4glMNIJ82XWMcr","country_code":"US","display_name":"TMO","amount":5,"type":"Standard","adults":"2","childrens":"1"}
/// message : "Payment Intent created successfully"
/// error : null
/// statusCode : 200

class GeneratePaymentIntentResponse {
  GeneratePaymentIntentResponse({
    GeneratePaymentData? data,
      String? message, 
      dynamic error, 
      num? statusCode,}){
    _data = data;
    _message = message;
    _error = error;
    _statusCode = statusCode;
}



  GeneratePaymentIntentResponse.fromJson(dynamic json) {
    _data = json['data'] != null ? GeneratePaymentData.fromJson(json['data']) : null;
    _message = json['message'];
    _error = json['error'];
    _statusCode = json['statusCode'];
  }
  GeneratePaymentData? _data;
  String? _message;
  dynamic _error;
  num? _statusCode;
GeneratePaymentIntentResponse copyWith({  GeneratePaymentData? data,
  String? message,
  dynamic error,
  num? statusCode,
}) => GeneratePaymentIntentResponse(  data: data ?? _data,
  message: message ?? _message,
  error: error ?? _error,
  statusCode: statusCode ?? _statusCode,
);
  GeneratePaymentData? get data => _data;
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