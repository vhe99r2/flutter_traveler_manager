import 'package:tmo_institution/features/purachase_history/data/model/subscription/subscription_history_data.dart';

/// data : [{"id":8,"planId":1,"plan":{"id":1,"size":1024,"plan_details":"1024 GB data storage \n data import \n Organization Dashboard \n 1 User License","monthly_features":"Collection Management \n 10 images to 3D scans \n Visitor Site Creation \n 1 Indoor site with variations \n 1 Outdoor site with variations \n 20 Generated Images \n 10 Generated Videos (10 Seconds each)","price":null,"currency":null,"created_at":"2025-01-24T06:11:39.134Z","updated_at":"2025-01-24T06:11:39.134Z","status":true},"startDate":"2026-01-21T11:05:48.563Z","endDate":"2026-02-21T11:05:48.563Z","isActive":true,"subscriptionType":"DOWNGRADE","previousPlanId":2,"paymentStatus":"SUCCESS","createdAt":"2026-01-21T11:05:46.607Z","updatedAt":"2026-01-21T11:05:48.564Z","transactionId":"2000001106797530","price":"$19.99"},{"id":5,"planId":2,"plan":{"id":2,"size":2048,"plan_details":"2048 GB data storage \n data import \n Organization Dashboard \n 1 User License","monthly_features":"Collection Management \n 10 images to 3D scans \n Visitor Site Creation \n 1 Indoor site with variations \n 1 Outdoor site with variations \n 20 Generated Images \n 10 Generated Videos (10 Seconds each)","price":null,"currency":null,"created_at":"2025-01-24T06:11:39.149Z","updated_at":"2025-01-24T06:11:39.149Z","status":true},"startDate":"2026-01-21T10:43:51.305Z","endDate":"2026-02-21T10:43:51.305Z","isActive":false,"subscriptionType":"PURCHASE","previousPlanId":null,"paymentStatus":"SUCCESS","createdAt":"2026-01-21T10:43:49.251Z","updatedAt":"2026-01-21T10:55:36.276Z","transactionId":"2000001106803574","price":null},{"id":6,"planId":3,"plan":{"id":3,"size":4096,"plan_details":"4096 GB data storage \n data import \n Organization Dashboard \n 1 User License","monthly_features":"Collection Management \n 10 images to 3D scans \n Visitor Site Creation \n 1 Indoor site with variations \n 1 Outdoor site with variations \n 20 Generated Images \n 10 Generated Videos (10 Seconds each)","price":null,"currency":null,"created_at":"2025-01-24T06:11:39.153Z","updated_at":"2025-01-24T06:11:39.153Z","status":true},"startDate":"2026-01-21T10:55:36.284Z","endDate":"2026-02-21T10:55:36.284Z","isActive":false,"subscriptionType":"UPGRADE","previousPlanId":2,"paymentStatus":"SUCCESS","createdAt":"2026-01-21T10:55:33.296Z","updatedAt":"2026-01-21T11:02:32.868Z","transactionId":"2000001106902580","price":null},{"id":7,"planId":2,"plan":{"id":2,"size":2048,"plan_details":"2048 GB data storage \n data import \n Organization Dashboard \n 1 User License","monthly_features":"Collection Management \n 10 images to 3D scans \n Visitor Site Creation \n 1 Indoor site with variations \n 1 Outdoor site with variations \n 20 Generated Images \n 10 Generated Videos (10 Seconds each)","price":null,"currency":null,"created_at":"2025-01-24T06:11:39.149Z","updated_at":"2025-01-24T06:11:39.149Z","status":true},"startDate":"2026-01-21T11:02:32.873Z","endDate":"2026-02-21T11:02:32.873Z","isActive":false,"subscriptionType":"DOWNGRADE","previousPlanId":3,"paymentStatus":"SUCCESS","createdAt":"2026-01-21T11:02:29.802Z","updatedAt":"2026-01-21T11:05:48.555Z","transactionId":"2000001106803574","price":null}]
/// message : "Subscription history fetched successfully"
/// error : null
/// statusCode : 200

class SubcriptionPurchaseHistoryResponse {
  SubcriptionPurchaseHistoryResponse({
      List<SubscriptionHistoryData>? data,
      String? message, 
      dynamic error, 
      num? statusCode,}){
    _data = data;
    _message = message;
    _error = error;
    _statusCode = statusCode;
}

  SubcriptionPurchaseHistoryResponse.fromJson(dynamic json) {
    if (json['data'] != null) {
      _data = [];
      json['data'].forEach((v) {
        _data?.add(SubscriptionHistoryData.fromJson(v));
      });
    }
    _message = json['message'];
    _error = json['error'];
    _statusCode = json['statusCode'];
  }
  List<SubscriptionHistoryData>? _data;
  String? _message;
  dynamic _error;
  num? _statusCode;
SubcriptionPurchaseHistoryResponse copyWith({  List<SubscriptionHistoryData>? data,
  String? message,
  dynamic error,
  num? statusCode,
}) => SubcriptionPurchaseHistoryResponse(  data: data ?? _data,
  message: message ?? _message,
  error: error ?? _error,
  statusCode: statusCode ?? _statusCode,
);
  List<SubscriptionHistoryData>? get data => _data;
  String? get message => _message;
  dynamic get error => _error;
  num? get statusCode => _statusCode;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    if (_data != null) {
      map['data'] = _data?.map((v) => v.toJson()).toList();
    }
    map['message'] = _message;
    map['error'] = _error;
    map['statusCode'] = _statusCode;
    return map;
  }

}