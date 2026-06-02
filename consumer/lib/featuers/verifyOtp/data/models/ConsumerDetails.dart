import 'dart:convert';

ConsumerDetails consumerDetailsFromJson(String str) => ConsumerDetails.fromJson(json.decode(str));
String consumerDetailsToJson(ConsumerDetails data) => json.encode(data.toJson());
class ConsumerDetails {
  ConsumerDetails({
      num? id, 
      String? firstName, 
      String? lastName, 
      String? phoneId, 
      String? duoId, 
      num? userId, 
      num? primaryUseOfAppId, 
      num? contactCountryCode, 
      String? contactNumber, 
      dynamic profileImage, 
      String? createdAt,
      String? updatedAt,}){
    _id = id;
    _firstName = firstName;
    _lastName = lastName;
    _phoneId = phoneId;
    _duoId = duoId;
    _userId = userId;
    _primaryUseOfAppId = primaryUseOfAppId;
    _contactCountryCode = contactCountryCode;
    _contactNumber = contactNumber;
    _profileImage = profileImage;
    _createdAt = createdAt;
    _updatedAt = updatedAt;
}

  ConsumerDetails.fromJson(dynamic json) {
    _id = json['id'];
    _firstName = json['firstName'];
    _lastName = json['lastName'];
    _phoneId = json['phone_id'];
    _duoId = json['duo_id'];
    _userId = json['user_id'];
    _primaryUseOfAppId = json['primaryUseOfAppId'];
    _contactCountryCode = json['contact_country_code'];
    _contactNumber = json['contact_number'];
    _profileImage = json['profileImage'];
    _createdAt = json['createdAt'];
    _updatedAt = json['updatedAt'];
  }
  num? _id;
  String? _firstName;
  String? _lastName;
  String? _phoneId;
  String? _duoId;
  num? _userId;
  num? _primaryUseOfAppId;
  num? _contactCountryCode;
  String? _contactNumber;
  dynamic _profileImage;
  String? _createdAt;
  String? _updatedAt;

  num? get id => _id;
  String? get firstName => _firstName;
  String? get lastName => _lastName;
  String? get phoneId => _phoneId;
  String? get duoId => _duoId;
  num? get userId => _userId;
  num? get primaryUseOfAppId => _primaryUseOfAppId;
  num? get contactCountryCode => _contactCountryCode;
  String? get contactNumber => _contactNumber;
  dynamic get profileImage => _profileImage;
  String? get createdAt => _createdAt;
  String? get updatedAt => _updatedAt;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = _id;
    map['firstName'] = _firstName;
    map['lastName'] = _lastName;
    map['phone_id'] = _phoneId;
    map['duo_id'] = _duoId;
    map['user_id'] = _userId;
    map['primaryUseOfAppId'] = _primaryUseOfAppId;
    map['contact_country_code'] = _contactCountryCode;
    map['contact_number'] = _contactNumber;
    map['profileImage'] = _profileImage;
    map['createdAt'] = _createdAt;
    map['updatedAt'] = _updatedAt;
    return map;
  }

}