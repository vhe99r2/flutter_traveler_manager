

import 'package:tmo_institution/features/plan_and_usage/organization_plan_and_usage/data/models/subscription_plans_purchase/subscription_plan_purchase_data.dart';

/// data : {"productId":"CC_L_us_ca_01"}
/// message : "Payment processed successfully"
/// error : null
/// statusCode : 200

class SubscriptionPlanPurchaseResponse {
  SubscriptionPlanPurchaseResponse({
    SubscriptionPlanPurchaseData? data,
      String? message, 
      dynamic error, 
      num? statusCode,}){
    _data = data;
    _message = message;
    _error = error;
    _statusCode = statusCode;
}

  SubscriptionPlanPurchaseResponse.fromJson(dynamic json) {
    _data = json['data'] != null ? SubscriptionPlanPurchaseData.fromJson(json['data']) : null;
    _message = json['message'];
    _error = json['error'];
    _statusCode = json['statusCode'];
  }
  SubscriptionPlanPurchaseData? _data;
  String? _message;
  dynamic _error;
  num? _statusCode;
SubscriptionPlanPurchaseResponse copyWith({  SubscriptionPlanPurchaseData? data,
  String? message,
  dynamic error,
  num? statusCode,
}) => SubscriptionPlanPurchaseResponse(  data: data ?? _data,
  message: message ?? _message,
  error: error ?? _error,
  statusCode: statusCode ?? _statusCode,
);
  SubscriptionPlanPurchaseData? get data => _data;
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