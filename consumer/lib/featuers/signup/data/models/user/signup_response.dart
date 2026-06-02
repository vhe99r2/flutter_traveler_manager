class SignupResponse {
  SignupResponse({
      num? statusCode, 
      String? status,
      SignupData? data,
      String? message, 
      String? error,}){
    _statusCode = statusCode;
    _status = status;
    _data = data;
    _message = message;
    _error = error;
}

  SignupResponse.fromJson(dynamic json) {
    _statusCode = json['statusCode'];
    _status = json['status'];
    _data = json['data'] != null ? SignupData.fromJson(json['data']) : null;
    _message = json['message'];
    _error = json['error'];
  }
  num? _statusCode;
  String? _status;
  SignupData? _data;
  String? _message;
  String? _error;
  SignupResponse copyWith({  num? statusCode,
  String? status,
    SignupData? data,
  String? message,
  String? error,
}) => SignupResponse(  statusCode: statusCode ?? _statusCode,
  status: status ?? _status,
  data: data ?? _data,
  message: message ?? _message,
  error: error ?? _error,
);
  num? get statusCode => _statusCode;
  String? get status => _status;
  SignupData? get data => _data;
  String? get message => _message;
  String? get error => _error;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['statusCode'] = _statusCode;
    map['status'] = _status;
    if (_data != null) {
      map['data'] = _data?.toJson();
    }
    map['message'] = _message;
    map['error'] = _error;
    return map;
  }

}

class SignupData {
  SignupData({
      String? email, 
      String? role,}){
    _email = email;
    _role = role;
}

  SignupData.fromJson(dynamic json) {
    _email = json['email'];
    _role = json['role'];
  }
  String? _email;
  String? _role;
  SignupData copyWith({  String? email,
  String? role,
}) => SignupData(  email: email ?? _email,
  role: role ?? _role,
);
  String? get email => _email;
  String? get role => _role;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['email'] = _email;
    map['role'] = _role;
    return map;
  }

}