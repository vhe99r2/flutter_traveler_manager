

class ResentEmailResponse {
  ResentEmailResponse({
      bool? data, 
      String? message, 
      dynamic error, 
      num? statusCode,}){
    _data = data;
    _message = message;
    _error = error;
    _statusCode = statusCode;
}

  ResentEmailResponse.fromJson(dynamic json) {
    _data = json['data'];
    _message = json['message'];
    _error = json['error'];
    _statusCode = json['statusCode'];
  }
  bool? _data;
  String? _message;
  dynamic _error;
  num? _statusCode;
  ResentEmailResponse copyWith({  bool? data,
  String? message,
  dynamic error,
  num? statusCode,
}) => ResentEmailResponse(  data: data ?? _data,
  message: message ?? _message,
  error: error ?? _error,
  statusCode: statusCode ?? _statusCode,
);
  bool? get data => _data;
  String? get message => _message;
  dynamic get error => _error;
  num? get statusCode => _statusCode;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['data'] = _data;
    map['message'] = _message;
    map['error'] = _error;
    map['statusCode'] = _statusCode;
    return map;
  }

}