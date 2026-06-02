import 'dart:convert';

OrganizationLocation organizationLocationFromJson(String str) => OrganizationLocation.fromJson(json.decode(str));
String organizationLocationToJson(OrganizationLocation data) => json.encode(data.toJson());
class OrganizationLocation {
  OrganizationLocation({
      num? id, 
      String? locationName, 
      num? organizationDetailId, 
      num? createdBy, 
      bool? status, 
      String? createdAt, 
      String? updatedAt, 
      String? street, 
      String? city, 
      String? province, 
      String? postalCode, 
      String? country, 
      bool? mainLocation, 
      String? state,}){
    _id = id;
    _locationName = locationName;
    _organizationDetailId = organizationDetailId;
    _createdBy = createdBy;
    _status = status;
    _createdAt = createdAt;
    _updatedAt = updatedAt;
    _street = street;
    _city = city;
    _province = province;
    _postalCode = postalCode;
    _country = country;
    _mainLocation = mainLocation;
    _state = state;
}

  OrganizationLocation.fromJson(dynamic json) {
    _id = json['id'];
    _locationName = json['location_name'];
    _organizationDetailId = json['organization_detail_id'];
    _createdBy = json['created_by'];
    _status = json['status'];
    _createdAt = json['created_at'];
    _updatedAt = json['updated_at'];
    _street = json['street'];
    _city = json['city'];
    _province = json['province'];
    _postalCode = json['postal_code'];
    _country = json['country'];
    _mainLocation = json['main_location'];
    _state = json['state'];
  }
  num? _id;
  String? _locationName;
  num? _organizationDetailId;
  num? _createdBy;
  bool? _status;
  String? _createdAt;
  String? _updatedAt;
  String? _street;
  String? _city;
  String? _province;
  String? _postalCode;
  String? _country;
  bool? _mainLocation;
  String? _state;

  num? get id => _id;
  String? get locationName => _locationName;
  num? get organizationDetailId => _organizationDetailId;
  num? get createdBy => _createdBy;
  bool? get status => _status;
  String? get createdAt => _createdAt;
  String? get updatedAt => _updatedAt;
  String? get street => _street;
  String? get city => _city;
  String? get province => _province;
  String? get postalCode => _postalCode;
  String? get country => _country;
  bool? get mainLocation => _mainLocation;
  String? get state => _state;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = _id;
    map['location_name'] = _locationName;
    map['organization_detail_id'] = _organizationDetailId;
    map['created_by'] = _createdBy;
    map['status'] = _status;
    map['created_at'] = _createdAt;
    map['updated_at'] = _updatedAt;
    map['street'] = _street;
    map['city'] = _city;
    map['province'] = _province;
    map['postal_code'] = _postalCode;
    map['country'] = _country;
    map['main_location'] = _mainLocation;
    map['state'] = _state;
    return map;
  }

}