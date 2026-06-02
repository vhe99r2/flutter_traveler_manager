import 'dart:ffi';

import '../invite_site_contact/Invite_site_contact_data.dart';
class InviteTmoSiteQrData {

  InviteTmoSiteQrData({
num? id,
num? adults,
num? childrens,
String? type,
num? amount,
String? currency,
String? paymentStatus,
num? organizationTmoSiteId,
num? userId,
num? remainingAdults,
num? remainingChildrens,
String? createdAt,
String? qrCode,
String? qrCodeChild,
String? encodedSiteId,

List<InviteSiteContactData>? invitesAdults,
List<InviteSiteContactData>? invitesChildren,}){
_id = id;
_adults = adults;
_childrens = childrens;
_type = type;
_amount = amount;
_currency = currency;
_paymentStatus = paymentStatus;
_organizationTmoSiteId = organizationTmoSiteId;
_userId = userId;
_createdAt = createdAt;
_qrCode = qrCode;
_invitesAdults = invitesAdults;
_invitesChildren = invitesChildren;
}

  InviteTmoSiteQrData.fromJson(dynamic json) {
_id = json['id'];
_adults = json['adults'];
_childrens = json['childrens'];
_type = json['type'];
_amount = json['amount'];
_currency = json['currency'];
_paymentStatus = json['payment_status'];
_organizationTmoSiteId = json['organization_tmo_site_id'];
_userId = json['user_id'];
_createdAt = json['created_at'];
_qrCode = json['qr_code'];
_qrCodeChild = json['qr_code_child'];
_encodedSiteId = json['encoded_site_id'];
_remainingAdults = json['remaining_adults'];
_remainingChildrens = json['remaining_children'];
if (json['invites_adults'] != null) {
_invitesAdults = [];
json['invites_adults'].forEach((v) {
_invitesAdults?.add(InviteSiteContactData.fromJson(v));
});
}
if (json['invites_children'] != null) {
_invitesChildren = [];
json['invites_children'].forEach((v) {
_invitesChildren?.add(InviteSiteContactData.fromJson(v));
});
}
}
num? _id;
num? _adults;
num? _childrens;
String? _type;
num? _amount;
String? _currency;
String? _paymentStatus;
num? _organizationTmoSiteId;
num? _userId;
num? _remainingAdults;
num? _remainingChildrens;
String? _encodedSiteId;
String? _qrCodeChild;
String? _createdAt;
String? _qrCode;
List<InviteSiteContactData>? _invitesAdults;
List<InviteSiteContactData>? _invitesChildren;
InviteTmoSiteQrData copyWith({  num? id,
num? adults,
num? childrens,
String? type,
num? amount,
String? currency,
String? paymentStatus,
num? organizationTmoSiteId,
num? userId,
String? createdAt,
String? qrCode,
  num? remainingAdults,
  num? remainingChildrens,
  String? encodedSiteId,
  String? qrCodeChild,
List<InviteSiteContactData>? invitesAdults,
List<InviteSiteContactData>? invitesChildren,
}) => InviteTmoSiteQrData(  id: id ?? _id,
adults: adults ?? _adults,
childrens: childrens ?? _childrens,
type: type ?? _type,
amount: amount ?? _amount,
currency: currency ?? _currency,
paymentStatus: paymentStatus ?? _paymentStatus,
organizationTmoSiteId: organizationTmoSiteId ?? _organizationTmoSiteId,
userId: userId ?? _userId,
createdAt: createdAt ?? _createdAt,
qrCode: qrCode ?? _qrCode,
invitesAdults: invitesAdults ?? _invitesAdults,
invitesChildren: invitesChildren ?? _invitesChildren,
  remainingAdults: remainingAdults ?? _remainingAdults,
  remainingChildrens: remainingChildrens ?? _remainingChildrens,
  encodedSiteId: encodedSiteId ?? _encodedSiteId,
  qrCodeChild: qrCodeChild ?? _qrCodeChild,
);
num? get id => _id;
num? get adults => _adults;
num? get childrens => _childrens;
String? get type => _type;
num? get amount => _amount;
String? get currency => _currency;
String? get paymentStatus => _paymentStatus;
num? get organizationTmoSiteId => _organizationTmoSiteId;
num? get userId => _userId;
String? get createdAt => _createdAt;
String? get qrCode => _qrCode;
String? get qrCodeChild => _qrCodeChild;
String? get encodedSiteId => _encodedSiteId;
num? get remainingAdults => _remainingAdults;
num? get remainingChildrens => _remainingChildrens;
List<InviteSiteContactData>? get invitesAdults => _invitesAdults;
List<InviteSiteContactData>? get invitesChildren => _invitesChildren;

Map<String, dynamic> toJson() {
final map = <String, dynamic>{};
map['id'] = _id;
map['adults'] = _adults;
map['childrens'] = _childrens;
map['type'] = _type;
map['amount'] = _amount;
map['currency'] = _currency;
map['payment_status'] = _paymentStatus;
map['organization_tmo_site_id'] = _organizationTmoSiteId;
map['user_id'] = _userId;
map['created_at'] = _createdAt;
map['qr_code'] = _qrCode;
map['qr_code_child'] = _qrCodeChild;
map['encoded_site_id'] = _encodedSiteId;
map['remaining_adults'] = _remainingAdults;
map['remaining_children'] = _remainingChildrens;
if (_invitesAdults != null) {
map['invites_adults'] = _invitesAdults?.map((v) => v.toJson()).toList();
}
if (_invitesChildren != null) {
map['invites_children'] = _invitesChildren?.map((v) => v.toJson()).toList();
}
return map;
}

}