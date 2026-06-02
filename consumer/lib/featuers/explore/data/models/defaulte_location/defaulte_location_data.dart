/// id : 1
/// location_name : "Central Park"
/// city : "New York"
/// state : "NY"
/// country : "USA"
/// latitude : 40.785091
/// longitude : -73.968285
/// created_by : 185
/// status : true
/// created_at : "2026-02-06T16:41:10.000Z"
/// updated_at : "2026-02-06T16:41:10.000Z"
/// deleted_at : null
/// isDefault : true

class DefaultLocationData {
  DefaultLocationData({
      num? id, 
      String? locationName, 
      String? city, 
      String? state, 
      String? country, 
      num? latitude, 
      num? longitude, 
      num? createdBy, 
      bool? status, 
      String? createdAt, 
      String? updatedAt, 
      dynamic deletedAt, 
      bool? isDefault,}){
    _id = id;
    _locationName = locationName;
    _city = city;
    _state = state;
    _country = country;
    _latitude = latitude;
    _longitude = longitude;
    _createdBy = createdBy;
    _status = status;
    _createdAt = createdAt;
    _updatedAt = updatedAt;
    _deletedAt = deletedAt;
    _isDefault = isDefault;
}

  DefaultLocationData.fromJson(dynamic json) {
    _id = json['id'];
    _locationName = json['location_name'];
    _city = json['city'];
    _state = json['state'];
    _country = json['country'];
    _latitude = json['latitude'];
    _longitude = json['longitude'];
    _createdBy = json['created_by'];
    _status = json['status'];
    _createdAt = json['created_at'];
    _updatedAt = json['updated_at'];
    _deletedAt = json['deleted_at'];
    _isDefault = json['isDefault'];
  }
  num? _id;
  String? _locationName;
  String? _city;
  String? _state;
  String? _country;
  num? _latitude;
  num? _longitude;
  num? _createdBy;
  bool? _status;
  String? _createdAt;
  String? _updatedAt;
  dynamic _deletedAt;
  bool? _isDefault;
  DefaultLocationData copyWith({  num? id,
  String? locationName,
  String? city,
  String? state,
  String? country,
  num? latitude,
  num? longitude,
  num? createdBy,
  bool? status,
  String? createdAt,
  String? updatedAt,
  dynamic deletedAt,
  bool? isDefault,
}) => DefaultLocationData(  id: id ?? _id,
  locationName: locationName ?? _locationName,
  city: city ?? _city,
  state: state ?? _state,
  country: country ?? _country,
  latitude: latitude ?? _latitude,
  longitude: longitude ?? _longitude,
  createdBy: createdBy ?? _createdBy,
  status: status ?? _status,
  createdAt: createdAt ?? _createdAt,
  updatedAt: updatedAt ?? _updatedAt,
  deletedAt: deletedAt ?? _deletedAt,
  isDefault: isDefault ?? _isDefault,
);
  num? get id => _id;
  String? get locationName => _locationName;
  String? get city => _city;
  String? get state => _state;
  String? get country => _country;
  num? get latitude => _latitude;
  num? get longitude => _longitude;
  num? get createdBy => _createdBy;
  bool? get status => _status;
  String? get createdAt => _createdAt;
  String? get updatedAt => _updatedAt;
  dynamic get deletedAt => _deletedAt;
  bool? get isDefault => _isDefault;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = _id;
    map['location_name'] = _locationName;
    map['city'] = _city;
    map['state'] = _state;
    map['country'] = _country;
    map['latitude'] = _latitude;
    map['longitude'] = _longitude;
    map['created_by'] = _createdBy;
    map['status'] = _status;
    map['created_at'] = _createdAt;
    map['updated_at'] = _updatedAt;
    map['deleted_at'] = _deletedAt;
    map['isDefault'] = _isDefault;
    return map;
  }

}