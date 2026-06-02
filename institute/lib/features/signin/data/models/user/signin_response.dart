class SigninResponse {
  SigninResponse({
      List<Data>? data, 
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

  SigninResponse.fromJson(dynamic json) {
    if (json['data'] != null) {
      _data = [];
      json['data'].forEach((v) {
        _data?.add(Data.fromJson(v));
      });
    }
    _message = json['message'];
    _status = json['status'];
    _error = json['error'];
    _statusCode = json['statusCode'];
  }
  List<Data>? _data;
  String? _message;
  String? _status;
  dynamic _error;
  num? _statusCode;
SigninResponse copyWith({  List<Data>? data,
  String? message,
  String? status,
  dynamic error,
  num? statusCode,
}) => SigninResponse(  data: data ?? _data,
  message: message ?? _message,
  status: status ?? _status,
  error: error ?? _error,
  statusCode: statusCode ?? _statusCode,
);
  List<Data>? get data => _data;
  String? get message => _message;
  String? get status => _status;
  dynamic get error => _error;
  num? get statusCode => _statusCode;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    if (_data != null) {
      map['data'] = _data?.map((v) => v.toJson()).toList();
    }
    map['message'] = _message;
    map['status'] = _status;
    map['error'] = _error;
    map['statusCode'] = _statusCode;
    return map;
  }
}

class Data {
  Data({
      String? email, 
      String? accessToken, 
      String? refreshToken, 
      String? role,}){
    _email = email;
    _accessToken = accessToken;
    _refreshToken = refreshToken;
    _role = role;
}

  Data.fromJson(dynamic json) {
    _email = json['email'];
    _accessToken = json['accessToken'];
    _refreshToken = json['refreshToken'];
    _role = json['role'];
  }
  String? _email;
  String? _accessToken;
  String? _refreshToken;
  String? _role;
Data copyWith({  String? email,
  String? accessToken,
  String? refreshToken,
  String? role,
}) => Data(  email: email ?? _email,
  accessToken: accessToken ?? _accessToken,
  refreshToken: refreshToken ?? _refreshToken,
  role: role ?? _role,
);
  String? get email => _email;
  String? get accessToken => _accessToken;
  String? get refreshToken => _refreshToken;
  String? get role => _role;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['email'] = _email;
    map['accessToken'] = _accessToken;
    map['refreshToken'] = _refreshToken;
    map['role'] = _role;
    return map;
  }

}