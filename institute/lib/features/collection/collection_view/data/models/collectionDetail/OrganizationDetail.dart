import 'dart:convert';

OrganizationDetail organizationDetailFromJson(String str) => OrganizationDetail.fromJson(json.decode(str));
String organizationDetailToJson(OrganizationDetail data) => json.encode(data.toJson());
class OrganizationDetail {
  OrganizationDetail({
      num? id, 
      String? companyName, 
      String? industry, 
      String? companyWebsite, 
      num? companySize, 
      num? primaryUseOfAppId, 
      num? organizationCollectionSize, 
      String? createdAt, 
      String? updatedAt, 
      num? userId, 
      num? planId,}){
    _id = id;
    _companyName = companyName;
    _industry = industry;
    _companyWebsite = companyWebsite;
    _companySize = companySize;
    _primaryUseOfAppId = primaryUseOfAppId;
    _organizationCollectionSize = organizationCollectionSize;
    _createdAt = createdAt;
    _updatedAt = updatedAt;
    _userId = userId;
    _planId = planId;
}

  OrganizationDetail.fromJson(dynamic json) {
    _id = json['id'];
    _companyName = json['company_name'];
    _industry = json['industry'];
    _companyWebsite = json['company_website'];
    _companySize = json['company_size'];
    _primaryUseOfAppId = json['primaryUseOfAppId'];
    _organizationCollectionSize = json['organization_collection_size'];
    _createdAt = json['created_at'];
    _updatedAt = json['updated_at'];
    _userId = json['user_id'];
    _planId = json['plan_id'];
  }
  num? _id;
  String? _companyName;
  String? _industry;
  String? _companyWebsite;
  num? _companySize;
  num? _primaryUseOfAppId;
  num? _organizationCollectionSize;
  String? _createdAt;
  String? _updatedAt;
  num? _userId;
  num? _planId;

  num? get id => _id;
  String? get companyName => _companyName;
  String? get industry => _industry;
  String? get companyWebsite => _companyWebsite;
  num? get companySize => _companySize;
  num? get primaryUseOfAppId => _primaryUseOfAppId;
  num? get organizationCollectionSize => _organizationCollectionSize;
  String? get createdAt => _createdAt;
  String? get updatedAt => _updatedAt;
  num? get userId => _userId;
  num? get planId => _planId;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = _id;
    map['company_name'] = _companyName;
    map['industry'] = _industry;
    map['company_website'] = _companyWebsite;
    map['company_size'] = _companySize;
    map['primaryUseOfAppId'] = _primaryUseOfAppId;
    map['organization_collection_size'] = _organizationCollectionSize;
    map['created_at'] = _createdAt;
    map['updated_at'] = _updatedAt;
    map['user_id'] = _userId;
    map['plan_id'] = _planId;
    return map;
  }

}