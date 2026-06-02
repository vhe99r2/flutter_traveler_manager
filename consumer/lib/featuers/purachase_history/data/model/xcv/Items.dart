import 'OrganizationTmoSite.dart';

/// id : 109
/// payment_intent_id : "pi_3RMQqwAiDbqGWPWk0pzqjfop"
/// adults : 1
/// childrens : 0
/// amount : 2
/// currency : "usd"
/// payment_status : "success"
/// organizationTmoSite : {"id":396,"photo_album_name":"ravi test mohali"}
/// created_at : "2025-05-08T09:34:55.048Z"

class Items {
  Items({
      num? id, 
      String? paymentIntentId, 
      num? adults, 
      num? childrens, 
      num? amount, 
      String? currency, 
      String? paymentStatus, 
      OrganizationTmoSite? organizationTmoSite, 
      String? createdAt,}){
    _id = id;
    _paymentIntentId = paymentIntentId;
    _adults = adults;
    _childrens = childrens;
    _amount = amount;
    _currency = currency;
    _paymentStatus = paymentStatus;
    _organizationTmoSite = organizationTmoSite;
    _createdAt = createdAt;
}

  Items.fromJson(dynamic json) {
    _id = json['id'];
    _paymentIntentId = json['payment_intent_id'];
    _adults = json['adults'];
    _childrens = json['childrens'];
    _amount = json['amount'];
    _currency = json['currency'];
    _paymentStatus = json['payment_status'];
    _organizationTmoSite = json['organizationTmoSite'] != null ? OrganizationTmoSite.fromJson(json['organizationTmoSite']) : null;
    _createdAt = json['created_at'];
  }
  num? _id;
  String? _paymentIntentId;
  num? _adults;
  num? _childrens;
  num? _amount;
  String? _currency;
  String? _paymentStatus;
  OrganizationTmoSite? _organizationTmoSite;
  String? _createdAt;
Items copyWith({  num? id,
  String? paymentIntentId,
  num? adults,
  num? childrens,
  num? amount,
  String? currency,
  String? paymentStatus,
  OrganizationTmoSite? organizationTmoSite,
  String? createdAt,
}) => Items(  id: id ?? _id,
  paymentIntentId: paymentIntentId ?? _paymentIntentId,
  adults: adults ?? _adults,
  childrens: childrens ?? _childrens,
  amount: amount ?? _amount,
  currency: currency ?? _currency,
  paymentStatus: paymentStatus ?? _paymentStatus,
  organizationTmoSite: organizationTmoSite ?? _organizationTmoSite,
  createdAt: createdAt ?? _createdAt,
);
  num? get id => _id;
  String? get paymentIntentId => _paymentIntentId;
  num? get adults => _adults;
  num? get childrens => _childrens;
  num? get amount => _amount;
  String? get currency => _currency;
  String? get paymentStatus => _paymentStatus;
  OrganizationTmoSite? get organizationTmoSite => _organizationTmoSite;
  String? get createdAt => _createdAt;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = _id;
    map['payment_intent_id'] = _paymentIntentId;
    map['adults'] = _adults;
    map['childrens'] = _childrens;
    map['amount'] = _amount;
    map['currency'] = _currency;
    map['payment_status'] = _paymentStatus;
    if (_organizationTmoSite != null) {
      map['organizationTmoSite'] = _organizationTmoSite?.toJson();
    }
    map['created_at'] = _createdAt;
    return map;
  }

}