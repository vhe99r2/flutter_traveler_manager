import 'dart:convert';

SourceDataItems itemsFromJson(String str) =>
    SourceDataItems.fromJson(json.decode(str));
String itemsToJson(SourceDataItems data) => json.encode(data.toJson());

class SourceDataItems {
  SourceDataItems(
      {num? id,
      String? firstName,
      String? lastName,
      String? type,
      String? address1,
      String? address2,
      String? address3,
      String? town,
      String? city,
      String? county,
      String? province,
      String? state,
      String? postcode,
      String? country,
      String? contact,
      num? organizationDetailId,
      num? createdBy,
      String? createdAt,
      String? updatedAt,
      bool? status,
      String? sourceType}) {
    _id = id;
    _firstName = firstName;
    _lastName = lastName;
    _type = type;
    _address1 = address1;
    _address2 = address2;
    _address3 = address3;
    _town = town;
    _city = city;
    _county = county;
    _province = province;
    _state = state;
    _postcode = postcode;
    _country = country;
    _contact = contact;
    _organizationDetailId = organizationDetailId;
    _createdBy = createdBy;
    _createdAt = createdAt;
    _updatedAt = updatedAt;
    _status = status;
    _sourceType = sourceType;
  }

  SourceDataItems.fromJson(dynamic json) {
    _id = json['id'];
    _firstName = json['first_name'] ?? json['name'];
    _lastName = json['last_name'];
    _type = json['type'];
    _address1 = json['address1'];
    _address2 = json['address2'];
    _address3 = json['address3'];
    _town = json['town'];
    _city = json['city'];
    _county = json['county'];
    _province = json['province'];
    _state = json['state'];
    _postcode = json['postcode'];
    _country = json['country'];
    _contact = json['contact'];
    _organizationDetailId = json['organization_detail_id'];
    _createdBy = json['created_by'];
    _createdAt = json['createdAt'];
    _updatedAt = json['updatedAt'];
    _status = json['status'];
    _sourceType = json['source_type'];
  }
  num? _id;
  String? _firstName;
  String? _lastName;
  String? _type;
  String? _address1;
  String? _address2;
  String? _address3;
  String? _town;
  String? _city;
  String? _county;
  String? _province;
  String? _state;
  String? _postcode;
  String? _country;
  String? _contact;
  num? _organizationDetailId;
  num? _createdBy;
  String? _createdAt;
  String? _updatedAt;
  bool? _status;
  String? _sourceType;

  num? get id => _id;
  String? get firstName => _firstName;
  String? get lastName => _lastName;
  String? get type => _type;
  String? get address1 => _address1;
  String? get address2 => _address2;
  String? get address3 => _address3;
  String? get town => _town;
  String? get city => _city;
  String? get county => _county;
  String? get province => _province;
  String? get state => _state;
  String? get postcode => _postcode;
  String? get country => _country;
  String? get contact => _contact;
  num? get organizationDetailId => _organizationDetailId;
  num? get createdBy => _createdBy;
  String? get createdAt => _createdAt;
  String? get updatedAt => _updatedAt;
  bool? get status => _status;
  String? get sourceType => _sourceType;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = _id;
    map['first_name'] = _firstName;
    map['last_name'] = _lastName;
    map['type'] = _type;
    map['address1'] = _address1;
    map['address2'] = _address2;
    map['address3'] = _address3;
    map['town'] = _town;
    map['city'] = _city;
    map['county'] = _county;
    map['province'] = _province;
    map['state'] = _state;
    map['postcode'] = _postcode;
    map['country'] = _country;
    map['contact'] = _contact;
    map['organization_detail_id'] = _organizationDetailId;
    map['created_by'] = _createdBy;
    map['createdAt'] = _createdAt;
    map['updatedAt'] = _updatedAt;
    map['status'] = _status;
    map['source_type'] = _sourceType;
    return map;
  }
}
