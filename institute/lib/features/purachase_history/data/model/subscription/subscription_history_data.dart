import 'package:tmo_institution/features/purachase_history/data/model/subscription/subscription_plan.dart';

/// id : 8
/// planId : 1
/// plan : {"id":1,"size":1024,"plan_details":"1024 GB data storage \n data import \n Organization Dashboard \n 1 User License","monthly_features":"Collection Management \n 10 images to 3D scans \n Visitor Site Creation \n 1 Indoor site with variations \n 1 Outdoor site with variations \n 20 Generated Images \n 10 Generated Videos (10 Seconds each)","price":null,"currency":null,"created_at":"2025-01-24T06:11:39.134Z","updated_at":"2025-01-24T06:11:39.134Z","status":true}
/// startDate : "2026-01-21T11:05:48.563Z"
/// endDate : "2026-02-21T11:05:48.563Z"
/// isActive : true
/// subscriptionType : "DOWNGRADE"
/// previousPlanId : 2
/// paymentStatus : "SUCCESS"
/// createdAt : "2026-01-21T11:05:46.607Z"
/// updatedAt : "2026-01-21T11:05:48.564Z"
/// transactionId : "2000001106797530"
/// price : "$19.99"

class SubscriptionHistoryData {
  SubscriptionHistoryData({
      num? id, 
      num? planId,
    SubscriptionPlan? plan,
      String? startDate, 
      String? endDate, 
      bool? isActive, 
      String? subscriptionType, 
      num? previousPlanId, 
      String? paymentStatus, 
      String? createdAt, 
      String? updatedAt, 
      String? transactionId, 
      String? price,}){
    _id = id;
    _planId = planId;
    _plan = plan;
    _startDate = startDate;
    _endDate = endDate;
    _isActive = isActive;
    _subscriptionType = subscriptionType;
    _previousPlanId = previousPlanId;
    _paymentStatus = paymentStatus;
    _createdAt = createdAt;
    _updatedAt = updatedAt;
    _transactionId = transactionId;
    _price = price;
}

  SubscriptionHistoryData.fromJson(dynamic json) {
    _id = json['id'];
    _planId = json['planId'];
    _plan = json['plan'] != null ? SubscriptionPlan.fromJson(json['plan']) : null;
    _startDate = json['startDate'];
    _endDate = json['endDate'];
    _isActive = json['isActive'];
    _subscriptionType = json['subscriptionType'];
    _previousPlanId = json['previousPlanId'];
    _paymentStatus = json['paymentStatus'];
    _createdAt = json['createdAt'];
    _updatedAt = json['updatedAt'];
    _transactionId = json['transactionId'];
    _price = json['price'];
  }
  num? _id;
  num? _planId;
  SubscriptionPlan? _plan;
  String? _startDate;
  String? _endDate;
  bool? _isActive;
  String? _subscriptionType;
  num? _previousPlanId;
  String? _paymentStatus;
  String? _createdAt;
  String? _updatedAt;
  String? _transactionId;
  String? _price;
  SubscriptionHistoryData copyWith({  num? id,
  num? planId,
    SubscriptionPlan? plan,
  String? startDate,
  String? endDate,
  bool? isActive,
  String? subscriptionType,
  num? previousPlanId,
  String? paymentStatus,
  String? createdAt,
  String? updatedAt,
  String? transactionId,
  String? price,
}) => SubscriptionHistoryData(  id: id ?? _id,
  planId: planId ?? _planId,
  plan: plan ?? _plan,
  startDate: startDate ?? _startDate,
  endDate: endDate ?? _endDate,
  isActive: isActive ?? _isActive,
  subscriptionType: subscriptionType ?? _subscriptionType,
  previousPlanId: previousPlanId ?? _previousPlanId,
  paymentStatus: paymentStatus ?? _paymentStatus,
  createdAt: createdAt ?? _createdAt,
  updatedAt: updatedAt ?? _updatedAt,
  transactionId: transactionId ?? _transactionId,
  price: price ?? _price,
);
  num? get id => _id;
  num? get planId => _planId;
  SubscriptionPlan? get plan => _plan;
  String? get startDate => _startDate;
  String? get endDate => _endDate;
  bool? get isActive => _isActive;
  String? get subscriptionType => _subscriptionType;
  num? get previousPlanId => _previousPlanId;
  String? get paymentStatus => _paymentStatus;
  String? get createdAt => _createdAt;
  String? get updatedAt => _updatedAt;
  String? get transactionId => _transactionId;
  String? get price => _price;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = _id;
    map['planId'] = _planId;
    if (_plan != null) {
      map['plan'] = _plan?.toJson();
    }
    map['startDate'] = _startDate;
    map['endDate'] = _endDate;
    map['isActive'] = _isActive;
    map['subscriptionType'] = _subscriptionType;
    map['previousPlanId'] = _previousPlanId;
    map['paymentStatus'] = _paymentStatus;
    map['createdAt'] = _createdAt;
    map['updatedAt'] = _updatedAt;
    map['transactionId'] = _transactionId;
    map['price'] = _price;
    return map;
  }

}