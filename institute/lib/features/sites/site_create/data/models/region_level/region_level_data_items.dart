/// id : 1
/// name : "City"
/// status : true
/// createdAt : "2025-04-17T05:04:06.852Z"
/// updatedAt : "2025-04-17T05:04:06.852Z"

class RegionLevelDataItems {
  RegionLevelDataItems({
      num? id, 
      String? name, 
      bool? status, 
      String? createdAt, 
      String? updatedAt,}){
    _id = id;
    _name = name;
    _status = status;
    _createdAt = createdAt;
    _updatedAt = updatedAt;
}

  RegionLevelDataItems.fromJson(dynamic json) {
    _id = json['id'];
    _name = json['name'];
    _status = json['status'];
    _createdAt = json['createdAt'];
    _updatedAt = json['updatedAt'];
  }
  num? _id;
  String? _name;
  bool? _status;
  String? _createdAt;
  String? _updatedAt;
  RegionLevelDataItems copyWith({  num? id,
  String? name,
  bool? status,
  String? createdAt,
  String? updatedAt,
}) => RegionLevelDataItems(  id: id ?? _id,
  name: name ?? _name,
  status: status ?? _status,
  createdAt: createdAt ?? _createdAt,
  updatedAt: updatedAt ?? _updatedAt,
);
  num? get id => _id;
  String? get name => _name;
  bool? get status => _status;
  String? get createdAt => _createdAt;
  String? get updatedAt => _updatedAt;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = _id;
    map['name'] = _name;
    map['status'] = _status;
    map['createdAt'] = _createdAt;
    map['updatedAt'] = _updatedAt;
    return map;
  }

}