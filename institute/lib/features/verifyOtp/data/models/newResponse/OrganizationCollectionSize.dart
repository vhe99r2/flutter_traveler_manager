import 'dart:convert';

OrganizationCollectionSize organizationCollectionSizeFromJson(String str) => OrganizationCollectionSize.fromJson(json.decode(str));
String organizationCollectionSizeToJson(OrganizationCollectionSize data) => json.encode(data.toJson());
class OrganizationCollectionSize {
  OrganizationCollectionSize({
      num? id, 
      String? name,}){
    _id = id;
    _name = name;
}

  OrganizationCollectionSize.fromJson(dynamic json) {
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