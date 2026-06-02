import 'ConsumerPrimaryUse.dart';
import 'dart:convert';

ConsumerDetails consumerDetailsFromJson(String str) => ConsumerDetails.fromJson(json.decode(str));
String consumerDetailsToJson(ConsumerDetails data) => json.encode(data.toJson());
class ConsumerDetails {
  ConsumerDetails({
    num? id,
    String? firstName,
    String? lastName,
    String? profileImage,
    String? bannerImage,
    String? countryName,
    int? language,
    num? contactCountryCode,
    String? contactNumber,
    ConsumerPrimaryUse? consumerPrimaryUse,}){
    _id = id;
    _firstName = firstName;
    _lastName = lastName;
    _profileImage = profileImage;
    _bannerImage = bannerImage;
    _countryName = countryName;
    _language = language;
    _contactCountryCode = contactCountryCode;
    _contactNumber = contactNumber;
    _consumerPrimaryUse = consumerPrimaryUse;
  }

  ConsumerDetails.fromJson(dynamic json) {
    _id = json['id'];
    _firstName = json['firstName'];
    _lastName = json['lastName'];
    _profileImage = json['profileImage'];
    _bannerImage = json['bannerImage'];
    _countryName = json['country_name'];
    _language = json['language'];
    _contactCountryCode = json['contact_country_code'];
    _contactNumber = json['contact_number'];
    _consumerPrimaryUse = json['ConsumerPrimaryUse'] != null ? ConsumerPrimaryUse.fromJson(json['ConsumerPrimaryUse']) : null;
  }
  num? _id;
  String? _firstName;
  String? _lastName;
  String? _profileImage;
  String? _bannerImage;
  String? _countryName;
  int? _language;
  num? _contactCountryCode;
  String? _contactNumber;
  ConsumerPrimaryUse? _consumerPrimaryUse;

  num? get id => _id;
  String? get firstName => _firstName;
  String? get lastName => _lastName;
  String? get profileImage => _profileImage;
  String? get bannerImage => _bannerImage;
  String? get countryName => _countryName;
  int? get language => _language;
  num? get contactCountryCode => _contactCountryCode;
  String? get contactNumber => _contactNumber;
  ConsumerPrimaryUse? get consumerPrimaryUse => _consumerPrimaryUse;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = _id;
    map['firstName'] = _firstName;
    map['lastName'] = _lastName;
    map['profileImage'] = _profileImage;
    map['bannerImage'] = _bannerImage;
    map['country_name'] = _countryName;
    map['language'] = _language;
    map['contact_country_code'] = _contactCountryCode;
    map['contact_number'] = _contactNumber;
    if (_consumerPrimaryUse != null) {
      map['ConsumerPrimaryUse'] = _consumerPrimaryUse?.toJson();
    }
    return map;
  }

}