import 'PrimaryUseOfApp.dart';
import 'CollectionSize.dart';
import 'CompanySize.dart';
import 'dart:convert';

OrganisationDetail organisationDetailFromJson(String str) => OrganisationDetail.fromJson(json.decode(str));
String organisationDetailToJson(OrganisationDetail data) => json.encode(data.toJson());
class OrganisationDetail {
  OrganisationDetail({
      num? id, 
      String? companyName, 
      String? industry, 
      String? companyWebsite, 
      num? userId, 
      num? planId, 
      String? email, 
      String? firstName, 
      String? lastName, 
      String? roleOfAdmin, 
      PrimaryUseOfApp? primaryUseOfApp, 
      CollectionSize? collectionSize, 
      CompanySize? companySize,}){
    _id = id;
    _companyName = companyName;
    _industry = industry;
    _companyWebsite = companyWebsite;
    _userId = userId;
    _planId = planId;
    _email = email;
    _firstName = firstName;
    _lastName = lastName;
    _roleOfAdmin = roleOfAdmin;
    _primaryUseOfApp = primaryUseOfApp;
    _collectionSize = collectionSize;
    _companySize = companySize;
}

  OrganisationDetail.fromJson(dynamic json) {
    _id = json['id'];
    _companyName = json['company_name'];
    _industry = json['industry'];
    _companyWebsite = json['company_website'];
    _userId = json['user_id'];
    _planId = json['plan_id'];
    _email = json['email'];
    _firstName = json['firstName'];
    _lastName = json['lastName'];
    _roleOfAdmin = json['roleOfAdmin'];
    _primaryUseOfApp = json['primary_use_of_app'] != null ? PrimaryUseOfApp.fromJson(json['primary_use_of_app']) : null;
    _collectionSize = json['collection_size'] != null ? CollectionSize.fromJson(json['collection_size']) : null;
    _companySize = json['company_size'] != null ? CompanySize.fromJson(json['company_size']) : null;
  }
  num? _id;
  String? _companyName;
  String? _industry;
  String? _companyWebsite;
  num? _userId;
  num? _planId;
  String? _email;
  String? _firstName;
  String? _lastName;
  String? _roleOfAdmin;
  PrimaryUseOfApp? _primaryUseOfApp;
  CollectionSize? _collectionSize;
  CompanySize? _companySize;

  num? get id => _id;
  String? get companyName => _companyName;
  String? get industry => _industry;
  String? get companyWebsite => _companyWebsite;
  num? get userId => _userId;
  num? get planId => _planId;
  String? get email => _email;
  String? get firstName => _firstName;
  String? get lastName => _lastName;
  String? get roleOfAdmin => _roleOfAdmin;
  PrimaryUseOfApp? get primaryUseOfApp => _primaryUseOfApp;
  CollectionSize? get collectionSize => _collectionSize;
  CompanySize? get companySize => _companySize;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = _id;
    map['company_name'] = _companyName;
    map['industry'] = _industry;
    map['company_website'] = _companyWebsite;
    map['user_id'] = _userId;
    map['plan_id'] = _planId;
    map['email'] = _email;
    map['firstName'] = _firstName;
    map['lastName'] = _lastName;
    map['roleOfAdmin'] = _roleOfAdmin;
    if (_primaryUseOfApp != null) {
      map['primary_use_of_app'] = _primaryUseOfApp?.toJson();
    }
    if (_collectionSize != null) {
      map['collection_size'] = _collectionSize?.toJson();
    }
    if (_companySize != null) {
      map['company_size'] = _companySize?.toJson();
    }
    return map;
  }

}