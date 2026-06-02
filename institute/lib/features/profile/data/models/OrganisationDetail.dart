import 'dart:convert';

import 'package:tmo_institution/features/signup/data/models/organizationTypes/organization_type_data_items.dart';

import '../../../signup/data/models/collectionSize/CollectionSizeItems.dart';
import '../../../signup/data/models/companySize/CompanySizeItems.dart';
import '../../../signup/data/models/primaryUseOfApp/primary_use_of_app_data.dart';

OrganisationDetail organisationDetailFromJson(String str) =>
    OrganisationDetail.fromJson(json.decode(str));
String organisationDetailToJson(OrganisationDetail data) =>
    json.encode(data.toJson());

class OrganisationDetail {
  OrganisationDetail({
    num? id,
    String? companyName,
    String? industry,
    String? companyWebsite,
    String? city,
    String? country,
    num? userId,
    num? planId,
    String? firstName,
    String? lastName,
    String? profileImage,
    String? bannerImage,
    String? homeImage,
    String? logoImage,
    String? email,
    String? roleOfAdmin,
    OrganizationTypeDataItems? organizationType,
    PrimaryUseOfAppData? primaryUseOfApp,
    CollectionSizeItems? collectionSize,
    CompanySizeItems? companySize,
  }) {
    _id = id;
    _companyName = companyName;
    _industry = industry;
    _companyWebsite = companyWebsite;
    _email = email;
    _userId = userId;
    _planId = planId;
    _firstName = firstName;
    _lastName = lastName;
    _profileImage = profileImage;
    _bannerImage = bannerImage;
    _organizationType= organizationType;
    _roleOfAdmin = roleOfAdmin;
    _primaryUseOfApp = primaryUseOfApp;
    _collectionSize = collectionSize;
    _companySize = companySize;
  }

  OrganisationDetail.fromJson(dynamic json) {
    _id = json['id'];
    _companyName = json['company_name'];
    _industry = json['industry'];
    _city = json['city'];
    _country = json['country'];
    _companyWebsite = json['company_website'];
    _email = json['email'];
    _userId = json['user_id'];
    _planId = json['plan_id'];
    _firstName = json['firstName'];
    _lastName = json['lastName'];
    _profileImage = json['profile_image'];
    _bannerImage = json['bannerImage'];
    _homeImage = json['home_screen_image'];
    _logoImage = json['logo_image'];
    _roleOfAdmin = json['roleOfAdmin'];

    _organizationType = json['organization_type'] != null
        ? OrganizationTypeDataItems.fromJson(json['organization_type'])
        : null;
    _primaryUseOfApp = json['primary_use_of_app'] != null
        ? PrimaryUseOfAppData.fromJson(json['primary_use_of_app'])
        : null;
    _collectionSize = json['collection_size'] != null
        ? CollectionSizeItems.fromJson(json['collection_size'])
        : null;
    _companySize = json['company_size'] != null
        ? CompanySizeItems.fromJson(json['company_size'])
        : null;
  }
  num? _id;
  String? _companyName;
  String? _industry;
  String? _companyWebsite;
  String? _city;
  String? _country;
  String? _email;
  num? _userId;
  num? _planId;
  String? _firstName;
  String? _profileImage;
  String? _bannerImage;
  String? _homeImage;
      String? _logoImage;
  String? _lastName;

  String? _roleOfAdmin;
  OrganizationTypeDataItems? _organizationType;
  PrimaryUseOfAppData? _primaryUseOfApp;
  CollectionSizeItems? _collectionSize;
  CompanySizeItems? _companySize;

  num? get id => _id;
  String? get companyName => _companyName;
  String? get industry => _industry;
  String? get city => _city;
  String? get country => _country;
  String? get companyWebsite => _companyWebsite;
  String? get email => _email;
  num? get userId => _userId;
  num? get planId => _planId;
  String? get firstName => _firstName;
  String? get lastName => _lastName;
  String? get roleOfAdmin => _roleOfAdmin;
  String? get profileImage => _profileImage;
  String? get bannerImage => _bannerImage;
  String? get homeImage => _homeImage;
  String? get logoImage => _logoImage;
  OrganizationTypeDataItems?  get organizationType=> _organizationType;
  PrimaryUseOfAppData? get primaryUseOfApp => _primaryUseOfApp;
  CollectionSizeItems? get collectionSize => _collectionSize;
  CompanySizeItems? get companySize => _companySize;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = _id;
    map['company_name'] = _companyName;
    map['industry'] = _industry;
    map['city'] = _city;
    map['country'] = _country;
    map['company_website'] = _companyWebsite;
    map['email'] = _email;
    map['user_id'] = _userId;
    map['plan_id'] = _planId;
    map['firstName'] = _firstName;
    map['lastName'] = _lastName;
    map['profile_image'] = _profileImage;
    map['bannerImage'] = _bannerImage;
    map['home_screen_image'] = _homeImage;
    map['logo_image'] = _logoImage;
    if (_roleOfAdmin != null) {
      map['roleOfAdmin'] = _roleOfAdmin;
    }

    if (_organizationType != null) {
      map['organization_type'] = _organizationType?.toJson();
    }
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
