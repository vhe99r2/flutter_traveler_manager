import 'plan_detail.dart';

/// organizationId : 95
/// plan : {"id":1,"size":1024,"plan_details":"1024 GB data storage \n data import \n Organization Dashboard \n 1 User License","monthly_features":"Collection Management \n 10 images to 3D scans \n Visitor Site Creation \n 1 Indoor site with variations \n 1 Outdoor site with variations \n 20 Generated Images \n 10 Generated Videos (10 Seconds each)","price":null,"currency":null,"created_at":"2025-01-24T06:11:39.134Z","updated_at":"2025-01-24T06:11:39.134Z","status":true}
/// numberOfUsers : 2
/// totalDataUsed : null
/// unit : "GB"

class Data {
  Data({
      num? organizationId,
       PlanDetail? plan,
      num? numberOfUsers,
      String ? activeOrganizationLicensePlanId,
      dynamic totalDataUsed,
      String? unit,}){
    _organizationId = organizationId;
    _plan = plan;
    _numberOfUsers = numberOfUsers;
    _totalDataUsed = totalDataUsed;
    _activeOrganizationLicensePlanId=activeOrganizationLicensePlanId;
    _unit = unit;
}

  Data.fromJson(dynamic json) {
    _organizationId = json['organizationId'];
    _plan = json['plan'] != null ? PlanDetail.fromJson(json['plan']) : null;
    _numberOfUsers = json['numberOfUsers'];
    _totalDataUsed = json['totalDataUsed'];
    _activeOrganizationLicensePlanId=json['organization_license_plan_id'];
    _unit = json['unit'];
  }
  num? _organizationId;
  PlanDetail? _plan;
  num? _numberOfUsers;
  dynamic _totalDataUsed;
  String? _unit;
  String? _activeOrganizationLicensePlanId;

Data copyWith({  num? organizationId,
  PlanDetail? plan,
  num? numberOfUsers,
  dynamic totalDataUsed,
  String? unit,
  String? activeOrganizationLicensePlanId,
}) => Data(  organizationId: organizationId ?? _organizationId,
  plan: plan ?? _plan,
  numberOfUsers: numberOfUsers ?? _numberOfUsers,
  totalDataUsed: totalDataUsed ?? _totalDataUsed,
  activeOrganizationLicensePlanId: activeOrganizationLicensePlanId?? _activeOrganizationLicensePlanId,
  unit: unit ?? _unit,
);
  num? get organizationId => _organizationId;
  PlanDetail? get plan => _plan;
  num? get numberOfUsers => _numberOfUsers;
  dynamic get totalDataUsed => _totalDataUsed;
  String? get activeOrganizationLicensePlanId => _activeOrganizationLicensePlanId;
  String? get unit => _unit;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['organizationId'] = _organizationId;
    if (_plan != null) {
      map['plan'] = _plan?.toJson();
    }
    map['numberOfUsers'] = _numberOfUsers;
    map['totalDataUsed'] = _totalDataUsed;
    map['organization_license_plan_id'] = _activeOrganizationLicensePlanId;
    map['unit'] = _unit;
    return map;
  }

}