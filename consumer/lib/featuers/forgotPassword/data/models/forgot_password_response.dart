class ForgotPasswordResponse  {
  ForgotPasswordResponse({

      String? message,
      String? error,
      num? statusCode,}){

    _message = message;
    _error = error;
    _statusCode = statusCode;
}

  ForgotPasswordResponse.fromJson(dynamic json) {

    _message = json['message'];
    _error = json['error'];
    _statusCode = json['statusCode'];
  }

  String? _message;
  String? _error;
  num? _statusCode;
ForgotPasswordResponse copyWith({  dynamic data,
  String? message,
  String? status,
  String? error,
  num? statusCode,
}) => ForgotPasswordResponse(
  message: message ?? _message,
  error: error ?? _error,
  statusCode: statusCode ?? _statusCode,
);

  String? get message => _message;
  String? get error => _error;
  num? get statusCode => _statusCode;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};

    map['message'] = _message;
    map['error'] = _error;
    map['statusCode'] = _statusCode;
    return map;
  }

}