/// id : 1
/// name : "Admin"
/// description : "vhg"

class OrganizationMemberRoles {
  OrganizationMemberRoles({
      num? id, 
      String? name, 
      String? description,}){
    _id = id;
    _name = name;
    _description = description;
}

  OrganizationMemberRoles.fromJson(dynamic json) {
    _id = json['id'];
    _name = json['name'];
    _description = json['description'];
  }
  num? _id;
  String? _name;
  String? _description;
OrganizationMemberRoles copyWith({  num? id,
  String? name,
  String? description,
}) => OrganizationMemberRoles(  id: id ?? _id,
  name: name ?? _name,
  description: description ?? _description,
);
  num? get id => _id;
  String? get name => _name;
  String? get description => _description;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = _id;
    map['name'] = _name;
    map['description'] = _description;
    return map;
  }

}