import 'dart:convert';

OrganizationPrimaryUse organizationPrimaryUseFromJson(String str) => OrganizationPrimaryUse.fromJson(json.decode(str));
String organizationPrimaryUseToJson(OrganizationPrimaryUse data) => json.encode(data.toJson());
class OrganizationPrimaryUse {
  OrganizationPrimaryUse({
      num? id, 
      String? name,}){
    _id = id;
    _name = name;
}

  OrganizationPrimaryUse.fromJson(dynamic json) {
    _id = json['id'];
    _name = json['name'];
  }
  num? _id;
  String? _name;

  num? get id => _id;
  String? get name => _name;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = _id;
    map['name'] = _name;
    return map;
  }

}