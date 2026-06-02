


import 'language_response_data.dart';

/// data : {"items":[{"id":1,"name":"English","code":"en","status":true}],"meta":{"totalItems":1,"totalPages":1,"currentPage":1}}
/// message : "Languages fetched successfully"
/// error : null
/// statusCode : 200

class LanguageResponse {
  LanguageResponse({
      LanguageResponseData? data,
      String? message, 
      dynamic error, 
      num? statusCode,}){
    _data = data;
    _message = message;
    _error = error;
    _statusCode = statusCode;
}

  LanguageResponse.fromJson(dynamic json) {
    _data = json['data'] != null ? LanguageResponseData.fromJson(json['data']) : null;
    _message = json['message'];
    _error = json['error'];
    _statusCode = json['statusCode'];
  }
  LanguageResponseData? _data;
  String? _message;
  dynamic _error;
  num? _statusCode;
LanguageResponse copyWith({  LanguageResponseData? data,
  String? message,
  dynamic error,
  num? statusCode,
}) => LanguageResponse(  data: data ?? _data,
  message: message ?? _message,
  error: error ?? _error,
  statusCode: statusCode ?? _statusCode,
);
  LanguageResponseData? get data => _data;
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