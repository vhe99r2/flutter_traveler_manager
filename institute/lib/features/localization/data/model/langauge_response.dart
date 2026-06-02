
import 'langauge_response_data.dart';

/// data : {"id":1,"name":"English","code":"en","status":true,"translation":"https://s3.amazonaws.com/app-i18n/en.json"}
/// message : "Translation language fetched successfully"
/// error : null
/// statusCode : 200

class LangaugeResponse {
  LangaugeResponse({
      LangaugeResponseData? data,
      String? message, 
      dynamic error, 
      num? statusCode,}){
    _data = data;
    _message = message;
    _error = error;
    _statusCode = statusCode;
}

  LangaugeResponse.fromJson(dynamic json) {
    _data = json['data'] != null ? LangaugeResponseData.fromJson(json['data']) : null;
    _message = json['message'];
    _error = json['error'];
    _statusCode = json['statusCode'];
  }
  LangaugeResponseData? _data;
  String? _message;
  dynamic _error;
  num? _statusCode;
LangaugeResponse copyWith({  LangaugeResponseData? data,
  String? message,
  dynamic error,
  num? statusCode,
}) => LangaugeResponse(  data: data ?? _data,
  message: message ?? _message,
  error: error ?? _error,
  statusCode: statusCode ?? _statusCode,
);
  LangaugeResponseData? get data => _data;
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