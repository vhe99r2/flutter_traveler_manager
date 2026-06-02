import 'User.dart';
import 'OrganizationMemberRoles.dart';
import 'dart:convert';

TeamMemberItems itemsFromJson(String str) => TeamMemberItems.fromJson(json.decode(str));
String itemsToJson(TeamMemberItems data) => json.encode(data.toJson());
class TeamMemberItems {
  TeamMemberItems({
      num? id, 
      String? firstName, 
      String? lastName,
      String? profileImage,
      User? user, 
      num? contactCountryCode, 
      String? contactNumber, 
      bool? status, 
      OrganizationMemberRoles? organizationMemberRoles,}){
    _id = id;
    _firstName = firstName;
    _lastName = lastName;
    _profileImage=profileImage;
    _user = user;
    _contactCountryCode = contactCountryCode;
    _contactNumber = contactNumber;
    _status = status;
    _organizationMemberRoles = organizationMemberRoles;
}

  TeamMemberItems.fromJson(dynamic json) {
    _id = json['id'];
    _firstName = json['first_name'];
    _lastName = json['last_name'];
    _profileImage=json['profile_image'];
    _user = json['user'] != null ? User.fromJson(json['user']) : null;
    _contactCountryCode = json['contact_country_code'];
    _contactNumber = json['contact_number'];
    _status = json['status'];
    _organizationMemberRoles = json['roleOfAdmin'] != null ? OrganizationMemberRoles.fromJson(json['roleOfAdmin']) : null;
  }
  num? _id;
  String? _firstName;
  String? _lastName;
  String? _profileImage;
  User? _user;
  num? _contactCountryCode;
  String? _contactNumber;
  bool? _status;
  OrganizationMemberRoles? _organizationMemberRoles;

  num? get id => _id;
  String? get firstName => _firstName;
  String? get lastName => _lastName;
  String? get  profileImage=>_profileImage;
  User? get user => _user;
  num? get contactCountryCode => _contactCountryCode;
  String? get contactNumber => _contactNumber;
  bool? get status => _status;
  OrganizationMemberRoles? get organizationMemberRoles => _organizationMemberRoles;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = _id;
    map['first_name'] = _firstName;
    map['last_name'] = _lastName;
    map['profile_image']=_profileImage;
    if (_user != null) {
      map['user'] = _user?.toJson();
    }
    map['contact_country_code'] = _contactCountryCode;
    map['contact_number'] = _contactNumber;
    map['status'] = _status;
    if (_organizationMemberRoles != null) {
      map['roleOfAdmin'] = _organizationMemberRoles?.toJson();
    }
    return map;
  }

}