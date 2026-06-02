import 'OrganisationDetail.dart';
import 'OrganizationLocation.dart';
import 'dart:convert';

import 'UserProfileSettings.dart';

ProfileData dataFromJson(String str) => ProfileData.fromJson(json.decode(str));
String dataToJson(ProfileData data) => json.encode(data.toJson());
class ProfileData {
  ProfileData({
      OrganisationDetail? organisationDetail, 
      OrganizationLocation? organizationLocation,
      UserProfileSettings? userProfileSettings,
      List<dynamic>? organizationTMOSites, 
      List<dynamic>? organizationFollowers,}){
    _organisationDetail = organisationDetail;
    _organizationLocation = organizationLocation;
    _organizationTMOSites = organizationTMOSites;
    _organizationFollowers = organizationFollowers;
}

  ProfileData.fromJson(dynamic json) {
    _organisationDetail = json['organisationDetail'] != null ? OrganisationDetail.fromJson(json['organisationDetail']) : null;
    _organizationLocation = json['organizationLocation'] != null ? OrganizationLocation.fromJson(json['organizationLocation']) : null;
    _userProfileSettings = json['userProfileSettings'] != null ? UserProfileSettings.fromJson(json['userProfileSettings']) : null;


    if (json['organizationTMOSites'] != null) {
      _organizationTMOSites = [];
      json['organizationTMOSites'].forEach((v) {
      //  _organizationTMOSites?.add(Dynamic.fromJson(v));
      });
    }
    if (json['organizationFollowers'] != null) {
      _organizationFollowers = [];
      json['organizationFollowers'].forEach((v) {
       // _organizationFollowers?.add(Dynamic.fromJson(v));
      });
    }
  }
  OrganisationDetail? _organisationDetail;
  OrganizationLocation? _organizationLocation;
  UserProfileSettings? _userProfileSettings;
  List<dynamic>? _organizationTMOSites;
  List<dynamic>? _organizationFollowers;

  OrganisationDetail? get organisationDetail => _organisationDetail;
  OrganizationLocation? get organizationLocation => _organizationLocation;
  UserProfileSettings? get userProfileSettings => _userProfileSettings;
  List<dynamic>? get organizationTMOSites => _organizationTMOSites;
  List<dynamic>? get organizationFollowers => _organizationFollowers;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    if (_organisationDetail != null) {
      map['organisationDetail'] = _organisationDetail?.toJson();
    }
    if (_organizationLocation != null) {
      map['organizationLocation'] = _organizationLocation?.toJson();
    }
    if (_userProfileSettings != null) {
      map['userProfileSettings'] = _userProfileSettings?.toJson();
    }
    if (_organizationTMOSites != null) {
      map['organizationTMOSites'] = _organizationTMOSites?.map((v) => v.toJson()).toList();
    }
    if (_organizationFollowers != null) {
      map['organizationFollowers'] = _organizationFollowers?.map((v) => v.toJson()).toList();
    }
    return map;
  }

}