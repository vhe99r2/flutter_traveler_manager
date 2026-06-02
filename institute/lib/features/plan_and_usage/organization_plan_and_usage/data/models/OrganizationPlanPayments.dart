/// id : 15
/// user_id : 3
/// organization_detail_plan_id : 2
/// payment_intent_id : "2000001121222940"
/// payment_status : "SUCCESS"
/// payment_method : "APPLE_IAP"
/// payment_invoice : "₹2499"
/// created_at : "2026-02-16T09:41:46.529Z"
/// updated_at : "2026-02-16T09:41:49.863Z"
/// status : true
/// start_date : "2026-02-13T08:09:55.000Z"
/// end_date : "2026-02-13T08:14:55.000Z"
/// is_active : true
/// subscription_type : "RENEWAL"
/// previous_plan_id : 2

class OrganizationPlanPayments {
  OrganizationPlanPayments({
      num? id, 
      num? userId, 
      num? organizationDetailPlanId, 
      String? paymentIntentId, 
      String? paymentStatus, 
      String? paymentMethod, 
      String? paymentInvoice, 
      String? createdAt, 
      String? updatedAt, 
      bool? status, 
      String? startDate, 
      String? endDate, 
      bool? isActive, 
      String? subscriptionType, 
      num? previousPlanId,}){
    _id = id;
    _userId = userId;
    _organizationDetailPlanId = organizationDetailPlanId;
    _paymentIntentId = paymentIntentId;
    _paymentStatus = paymentStatus;
    _paymentMethod = paymentMethod;
    _paymentInvoice = paymentInvoice;
    _createdAt = createdAt;
    _updatedAt = updatedAt;
    _status = status;
    _startDate = startDate;
    _endDate = endDate;
    _isActive = isActive;
    _subscriptionType = subscriptionType;
    _previousPlanId = previousPlanId;
}

  OrganizationPlanPayments.fromJson(dynamic json) {
    _id = json['id'];
    _userId = json['user_id'];
    _organizationDetailPlanId = json['organization_detail_plan_id'];
    _paymentIntentId = json['payment_intent_id'];
    _paymentStatus = json['payment_status'];
    _paymentMethod = json['payment_method'];
    _paymentInvoice = json['payment_invoice'];
    _createdAt = json['created_at'];
    _updatedAt = json['updated_at'];
    _status = json['status'];
    _startDate = json['start_date'];
    _endDate = json['end_date'];
    _isActive = json['is_active'];
    _subscriptionType = json['subscription_type'];
    _previousPlanId = json['previous_plan_id'];
  }
  num? _id;
  num? _userId;
  num? _organizationDetailPlanId;
  String? _paymentIntentId;
  String? _paymentStatus;
  String? _paymentMethod;
  String? _paymentInvoice;
  String? _createdAt;
  String? _updatedAt;
  bool? _status;
  String? _startDate;
  String? _endDate;
  bool? _isActive;
  String? _subscriptionType;
  num? _previousPlanId;
OrganizationPlanPayments copyWith({  num? id,
  num? userId,
  num? organizationDetailPlanId,
  String? paymentIntentId,
  String? paymentStatus,
  String? paymentMethod,
  String? paymentInvoice,
  String? createdAt,
  String? updatedAt,
  bool? status,
  String? startDate,
  String? endDate,
  bool? isActive,
  String? subscriptionType,
  num? previousPlanId,
}) => OrganizationPlanPayments(  id: id ?? _id,
  userId: userId ?? _userId,
  organizationDetailPlanId: organizationDetailPlanId ?? _organizationDetailPlanId,
  paymentIntentId: paymentIntentId ?? _paymentIntentId,
  paymentStatus: paymentStatus ?? _paymentStatus,
  paymentMethod: paymentMethod ?? _paymentMethod,
  paymentInvoice: paymentInvoice ?? _paymentInvoice,
  createdAt: createdAt ?? _createdAt,
  updatedAt: updatedAt ?? _updatedAt,
  status: status ?? _status,
  startDate: startDate ?? _startDate,
  endDate: endDate ?? _endDate,
  isActive: isActive ?? _isActive,
  subscriptionType: subscriptionType ?? _subscriptionType,
  previousPlanId: previousPlanId ?? _previousPlanId,
);
  num? get id => _id;
  num? get userId => _userId;
  num? get organizationDetailPlanId => _organizationDetailPlanId;
  String? get paymentIntentId => _paymentIntentId;
  String? get paymentStatus => _paymentStatus;
  String? get paymentMethod => _paymentMethod;
  String? get paymentInvoice => _paymentInvoice;
  String? get createdAt => _createdAt;
  String? get updatedAt => _updatedAt;
  bool? get status => _status;
  String? get startDate => _startDate;
  String? get endDate => _endDate;
  bool? get isActive => _isActive;
  String? get subscriptionType => _subscriptionType;
  num? get previousPlanId => _previousPlanId;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = _id;
    map['user_id'] = _userId;
    map['organization_detail_plan_id'] = _organizationDetailPlanId;
    map['payment_intent_id'] = _paymentIntentId;
    map['payment_status'] = _paymentStatus;
    map['payment_method'] = _paymentMethod;
    map['payment_invoice'] = _paymentInvoice;
    map['created_at'] = _createdAt;
    map['updated_at'] = _updatedAt;
    map['status'] = _status;
    map['start_date'] = _startDate;
    map['end_date'] = _endDate;
    map['is_active'] = _isActive;
    map['subscription_type'] = _subscriptionType;
    map['previous_plan_id'] = _previousPlanId;
    return map;
  }

}