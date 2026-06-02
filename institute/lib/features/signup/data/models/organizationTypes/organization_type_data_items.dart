
class OrganizationTypeDataItems {
  OrganizationTypeDataItems({
    num? id,
    String? name,
    bool? isRegional,
    bool? status,}){
    _id = id;
    _name = name;
    _isRegional = isRegional;
    _status = status;
  }

  OrganizationTypeDataItems.fromJson(dynamic json) {
    _id = json['id'];
    _name = json['name'];
    _isRegional = json['is_regional'];
    _status = json['status'];
  }
  num? _id;
  String? _name;
  bool? _isRegional;
  bool? _status;
  OrganizationTypeDataItems copyWith({  num? id,
    String? name,
    bool? isRegional,
    bool? status,
  }) => OrganizationTypeDataItems(  id: id ?? _id,
    name: name ?? _name,
    isRegional: isRegional ?? _isRegional,
    status: status ?? _status,
  );
  num? get id => _id;
  String? get name => _name;
  bool? get isRegional => _isRegional;
  bool? get status => _status;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = _id;
    map['name'] = _name;
    map['is_regional'] = _isRegional;
    map['status'] = _status;
    return map;
  }

}