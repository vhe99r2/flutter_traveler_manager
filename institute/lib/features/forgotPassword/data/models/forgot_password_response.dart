class ForgotPasswordResponse  {
  ForgotPasswordResponse({

      String? message, 
      String? status,
    String? error,
      num? statusCode,}){

    _message = message;
    _status = status;
    _error = error;
    _statusCode = statusCode;
}

  ForgotPasswordResponse.fromJson(dynamic json) {

    _message = json['message'];
    _status = json['status'];
    _error = json['error'];
    _statusCode = json['statusCode'];
  }

  String? _message;
  String? _status;
  String? _error;
  num? _statusCode;
ForgotPasswordResponse copyWith({  dynamic data,
  String? message,
  String? status,
  String? error,
  num? statusCode,
}) => ForgotPasswordResponse(
  message: message ?? _message,
  status: status ?? _status,
  error: error ?? _error,
  statusCode: statusCode ?? _statusCode,
);

  String? get message => _message;
  String? get status => _status;
  String? get error => _error;
  num? get statusCode => _statusCode;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};

    map['message'] = _message;
    map['status'] = _status;
    map['error'] = _error;
    map['statusCode'] = _statusCode;
    return map;
  }

}