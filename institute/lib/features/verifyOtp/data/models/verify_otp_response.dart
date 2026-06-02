
import 'package:tmo_institution/features/verifyOtp/data/models/verify_otp_data.dart';

class VerifyOtpResponse {
  VerifyOtpResponse({
      num? statusCode, 
      String? status,
    VerifyOtpDataModel? data,
      String? message,
     String? error,}){
    _statusCode = statusCode;
    _status = status;
    _data = data;
    _message = message;
    _error = error;
}

    VerifyOtpResponse.fromJson(Map<String, dynamic> json) {
    _statusCode = json['statusCode'];
    _status = json['status'];
    _data = json['data'] != null ? VerifyOtpDataModel.fromJson(json['data']) : null;
    _message = json['message'];
    _error = json['error'];
  }
  num? _statusCode;
  String? _status;
  VerifyOtpDataModel? _data;
  String? _message;
  String? _error;
VerifyOtpResponse copyWith({  num? statusCode,
  String? status,
  VerifyOtpDataModel? data,
  String? message,
  String? error,
}) => VerifyOtpResponse(  statusCode: statusCode ?? _statusCode,
  status: status ?? _status,
  data: data ?? _data,
  message: message ?? _message,
  error: error ?? _error,
);
  num? get statusCode => _statusCode;
  String? get status => _status;
  VerifyOtpDataModel? get data => _data;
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

