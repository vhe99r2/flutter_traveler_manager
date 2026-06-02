
import 'license_subscrption_data.dart';

/// data : {"items":[{"id":4,"referenceName":"1 Additional License","type":"AUTO_RENEWABLE_SUBSCRIPTION","productId":"CC_AL_01"},{"id":15,"referenceName":"2 Additional Licenses","type":"AUTO_RENEWABLE_SUBSCRIPTION","productId":"CC_AL_02"},{"id":26,"referenceName":"3 Additional Licenses","type":"AUTO_RENEWABLE_SUBSCRIPTION","productId":"CC_AL_03"},{"id":37,"referenceName":"4 Additional Licenses","type":"AUTO_RENEWABLE_SUBSCRIPTION","productId":"CC_AL_04"},{"id":48,"referenceName":"5 Additional Licenses","type":"AUTO_RENEWABLE_SUBSCRIPTION","productId":"CC_AL_05"},{"id":5,"referenceName":"10 Additional Licenses","type":"AUTO_RENEWABLE_SUBSCRIPTION","productId":"CC_AL_10"},{"id":6,"referenceName":"11 Additional Licenses","type":"AUTO_RENEWABLE_SUBSCRIPTION","productId":"CC_AL_11"},{"id":7,"referenceName":"12 Additional Licenses","type":"AUTO_RENEWABLE_SUBSCRIPTION","productId":"CC_AL_12"},{"id":8,"referenceName":"13 Additional Licenses","type":"AUTO_RENEWABLE_SUBSCRIPTION","productId":"CC_AL_13"},{"id":9,"referenceName":"14 Additional Licenses","type":"AUTO_RENEWABLE_SUBSCRIPTION","productId":"CC_AL_14"}],"meta":{"totalItems":50,"totalPages":5,"currentPage":1}}
/// message : "Subscription list fetched successfully"
/// error : null
/// statusCode : 200

class LicensesSubscriptionListResponse {
  LicensesSubscriptionListResponse({
    LicenseSubscrptionData? data,
      String? message, 
      dynamic error, 
      num? statusCode,}){
    _data = data;
    _message = message;
    _error = error;
    _statusCode = statusCode;
}

  LicensesSubscriptionListResponse.fromJson(dynamic json) {
    _data = json['data'] != null ? LicenseSubscrptionData.fromJson(json['data']) : null;
    _message = json['message'];
    _error = json['error'];
    _statusCode = json['statusCode'];
  }
  LicenseSubscrptionData? _data;
  String? _message;
  dynamic _error;
  num? _statusCode;
LicensesSubscriptionListResponse copyWith({  LicenseSubscrptionData? data,
  String? message,
  dynamic error,
  num? statusCode,
}) => LicensesSubscriptionListResponse(  data: data ?? _data,
  message: message ?? _message,
  error: error ?? _error,
  statusCode: statusCode ?? _statusCode,
);
  LicenseSubscrptionData? get data => _data;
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