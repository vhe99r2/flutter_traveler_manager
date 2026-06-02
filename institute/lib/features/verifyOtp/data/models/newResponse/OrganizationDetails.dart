
import 'dart:convert';
import '../../../../signup/data/models/organizationTypes/organization_type_data_items.dart';
import 'OrganizationCollectionSize.dart';
import 'OrganizationCompanySize.dart';
import 'OrganizationPrimaryUse.dart';


OrganizationDetails organizationDetailsFromJson(String str) => OrganizationDetails.fromJson(json.decode(str));
String organizationDetailsToJson(OrganizationDetails data) => json.encode(data.toJson());
class OrganizationDetails {
  OrganizationDetails({
    num? id,
    String? firstName,
    String? lastName,
    num? userId,
    num? contactCountryCode,
    String? contactNumber,
    String? createdAt,
    String? updatedAt,
    num? organizationDetailId,
    String? phoneId,
    String? duoId,
    dynamic profileImage,
    num? roleOfAdmin,
    String? email,
    String? companyName,
    String? companyWebsite,
    OrganizationPrimaryUse? organizationPrimaryUse,
    OrganizationCollectionSize? organizationCollectionSize,
    OrganizationCompanySize? organizationCompanySize,
    OrganizationTypeDataItems? organizationType,

  }){
    _id = id;
    _firstName = firstName;
    _lastName = lastName;
    _userId = userId;
    _contactCountryCode = contactCountryCode;
    _contactNumber = contactNumber;
    _createdAt = createdAt;
    _updatedAt = updatedAt;
    _organizationDetailId = organizationDetailId;
    _phoneId = phoneId;
    _duoId = duoId;
    _profileImage = profileImage;
    _roleOfAdmin = roleOfAdmin;
    _email = email;
    _companyName = companyName;
    _companyWebsite = companyWebsite;
    _organizationPrimaryUse = organizationPrimaryUse;
    _organizationCollectionSize = organizationCollectionSize;
    _organizationCompanySize = organizationCompanySize;
    _organizationType= organizationType;
  }

  OrganizationDetails.fromJson(dynamic json) {
    _id = json['id'];
    _firstName = json['first_name'];
    _lastName = json['last_name'];
    _userId = json['user_id'];
    _contactCountryCode = json['contact_country_code'];
    _contactNumber = json['contact_number'];
    _createdAt = json['created_at'];
    _updatedAt = json['updated_at'];
    _organizationDetailId = json['organization_detail_id'];
    _phoneId = json['phone_id'];
    _duoId = json['duo_id'];
    _profileImage = json['profile_image'];
    _roleOfAdmin = json['role_of_admin'];
    _email = json['email'];
    _companyName = json['company_name'];
    _companyWebsite = json['company_website'];
    _organizationType = json['organizationType'] != null
        ? OrganizationTypeDataItems.fromJson(json['organizationType'])
        : null;
    _organizationPrimaryUse = json['OrganizationPrimaryUse'] != null ? OrganizationPrimaryUse.fromJson(json['OrganizationPrimaryUse']) : null;
    _organizationCollectionSize = json['OrganizationCollectionSize'] != null ? OrganizationCollectionSize.fromJson(json['OrganizationCollectionSize']) : null;
    _organizationCompanySize = json['OrganizationCompanySize'] != null ? OrganizationCompanySize.fromJson(json['OrganizationCompanySize']) : null;
  }
  num? _id;
  String? _firstName;
  String? _lastName;
  num? _userId;
  num? _contactCountryCode;
  String? _contactNumber;
  String? _createdAt;
  String? _updatedAt;
  num? _organizationDetailId;
  String? _phoneId;
  String? _duoId;
  dynamic _profileImage;
  num? _roleOfAdmin;
  String? _email;
  String? _companyName;
  String? _companyWebsite;
  OrganizationPrimaryUse? _organizationPrimaryUse;
  OrganizationCollectionSize? _organizationCollectionSize;
  OrganizationCompanySize? _organizationCompanySize;
  OrganizationTypeDataItems? _organizationType;


  num? get id => _id;
  String? get firstName => _firstName;
  String? get lastName => _lastName;
  num? get userId => _userId;
  num? get contactCountryCode => _contactCountryCode;
  String? get contactNumber => _contactNumber;
  String? get createdAt => _createdAt;
  String? get updatedAt => _updatedAt;
  num? get organizationDetailId => _organizationDetailId;
  String? get phoneId => _phoneId;
  String? get duoId => _duoId;
  dynamic get profileImage => _profileImage;
  num? get roleOfAdmin => _roleOfAdmin;
  String? get email => _email;
  String? get companyName => _companyName;
  String? get companyWebsite => _companyWebsite;
  OrganizationTypeDataItems?  get organizationType=> _organizationType;
  OrganizationPrimaryUse? get organizationPrimaryUse => _organizationPrimaryUse;
  OrganizationCollectionSize? get organizationCollectionSize => _organizationCollectionSize;
  OrganizationCompanySize? get organizationCompanySize => _organizationCompanySize;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = _id;
    map['first_name'] = _firstName;
    map['last_name'] = _lastName;
    map['user_id'] = _userId;
    map['contact_country_code'] = _contactCountryCode;
    map['contact_number'] = _contactNumber;
    map['created_at'] = _createdAt;
    map['updated_at'] = _updatedAt;
    map['organization_detail_id'] = _organizationDetailId;
    map['phone_id'] = _phoneId;
    map['duo_id'] = _duoId;
    map['profile_image'] = _profileImage;
    map['role_of_admin'] = _roleOfAdmin;
    map['email'] = _email;
    map['company_name'] = _companyName;
    map['company_website'] = _companyWebsite;
    if (_organizationPrimaryUse != null) {
      map['OrganizationPrimaryUse'] = _organizationPrimaryUse?.toJson();
    }
    if (_organizationType != null) {
      map['organizationType'] = _organizationType?.toJson();
    }
    if (_organizationCollectionSize != null) {
      map['OrganizationCollectionSize'] = _organizationCollectionSize?.toJson();
    }
    if (_organizationCompanySize != null) {
      map['OrganizationCompanySize'] = _organizationCompanySize?.toJson();
    }
    return map;
  }

}