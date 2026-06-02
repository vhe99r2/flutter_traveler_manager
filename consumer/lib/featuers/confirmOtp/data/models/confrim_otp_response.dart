class ConfirmOtpResponse {
  ConfirmOtpResponse({
      dynamic data, 
      String? message, 
      String? status, 
      dynamic error, 
      num? statusCode,}){
    _data = data;
    _message = message;
    _status = status;
    _error = error;
    _statusCode = statusCode;
}

  ConfirmOtpResponse.fromJson(dynamic json) {
    _data = json['data'];
    _message = json['message'];
    _status = json['status'];
    _error = json['error'];
    _statusCode = json['statusCode'];
  }
  dynamic _data;
  String? _message;
  String? _status;
  dynamic _error;
  num? _statusCode;
ConfirmOtpResponse copyWith({  dynamic data,
  String? message,
  String? status,
  dynamic error,
  num? statusCode,
}) => ConfirmOtpResponse(  data: data ?? _data,
  message: message ?? _message,
  status: status ?? _status,
  error: error ?? _error,
  statusCode: statusCode ?? _statusCode,
);
  dynamic get data => _data;
  String? get message => _message;
  String? get status => _status;
  dynamic get error => _error;
  num? get statusCode => _statusCode;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['data'] = _data;
    map['message'] = _message;
    map['status'] = _status;
    map['error'] = _error;
    map['statusCode'] = _statusCode;
    return map;
  }

}