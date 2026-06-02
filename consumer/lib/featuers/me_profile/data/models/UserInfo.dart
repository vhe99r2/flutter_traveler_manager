import 'UserProfileSettings.dart';
import 'ConsumerDetails.dart';
import 'dart:convert';

UserInfo userInfoFromJson(String str) => UserInfo.fromJson(json.decode(str));
String userInfoToJson(UserInfo data) => json.encode(data.toJson());
class UserInfo {
  UserInfo({
    String? email,
    String? username,
    int? unreadNotificationsCount,
    UserProfileSettings? userProfileSettings,
    List<dynamic>? userVisitedTmoSites,
    ConsumerDetails? consumerDetails,
    List<dynamic>? organizationFollowers,}){
    _email = email;
    _username = username;
    _userProfileSettings = userProfileSettings;
    _userVisitedTmoSites = userVisitedTmoSites;
    _consumerDetails = consumerDetails;
    _organizationFollowers = organizationFollowers;
  }

  UserInfo.fromJson(dynamic json) {
    _email = json['email'];
    _username = json['username'];
    _unreadNotificationsCount = json['unreadNotificationsCount'];
    _userProfileSettings = json['UserProfileSettings'] != null ? UserProfileSettings.fromJson(json['UserProfileSettings']) : null;
    if (json['UserVisitedTmoSites'] != null) {
      _userVisitedTmoSites = [];
      json['UserVisitedTmoSites'].forEach((v) {
       // _userVisitedTmoSites?.add(Dynamic.fromJson(v));
      });
    }
    _consumerDetails = json['ConsumerDetails'] != null ? ConsumerDetails.fromJson(json['ConsumerDetails']) : null;
    if (json['OrganizationFollowers'] != null) {
      _organizationFollowers = [];
      json['OrganizationFollowers'].forEach((v) {
        //_organizationFollowers?.add(Dynamic.fromJson(v));
      });
    }
  }
  String? _email;
  String? _username;
  int? _unreadNotificationsCount;
  UserProfileSettings? _userProfileSettings;
  List<dynamic>? _userVisitedTmoSites;
  ConsumerDetails? _consumerDetails;
  List<dynamic>? _organizationFollowers;

  String? get email => _email;
  String? get username => _username;
  int? get unreadNotificationsCount => _unreadNotificationsCount;
  UserProfileSettings? get userProfileSettings => _userProfileSettings;
  List<dynamic>? get userVisitedTmoSites => _userVisitedTmoSites;
  ConsumerDetails? get consumerDetails => _consumerDetails;
  List<dynamic>? get organizationFollowers => _organizationFollowers;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['email'] = _email;
    map['username'] = _username;
    map['unreadNotificationsCount'] = _unreadNotificationsCount;
    if (_userProfileSettings != null) {
      map['UserProfileSettings'] = _userProfileSettings?.toJson();
    }
    if (_userVisitedTmoSites != null) {
      map['UserVisitedTmoSites'] = _userVisitedTmoSites?.map((v) => v.toJson()).toList();
    }
    if (_consumerDetails != null) {
      map['ConsumerDetails'] = _consumerDetails?.toJson();
    }
    if (_organizationFollowers != null) {
      map['OrganizationFollowers'] = _organizationFollowers?.map((v) => v.toJson()).toList();
    }
    return map;
  }

}