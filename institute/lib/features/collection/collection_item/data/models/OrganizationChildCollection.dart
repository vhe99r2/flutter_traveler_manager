import 'dart:convert';

OrganizationChildCollection organizationChildCollectionFromJson(String str) => OrganizationChildCollection.fromJson(json.decode(str));
String organizationChildCollectionToJson(OrganizationChildCollection data) => json.encode(data.toJson());
class OrganizationChildCollection {
  OrganizationChildCollection({
      dynamic parentSetId, 
      dynamic parentSetName,}){
    _parentSetId = parentSetId;
    _parentSetName = parentSetName;
}

  OrganizationChildCollection.fromJson(dynamic json) {
    _parentSetId = json['parent_set_id'];
    _parentSetName = json['parent_set_name'];
  }
  dynamic _parentSetId;
  dynamic _parentSetName;

  dynamic get parentSetId => _parentSetId;
  dynamic get parentSetName => _parentSetName;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['parent_set_id'] = _parentSetId;
    map['parent_set_name'] = _parentSetName;
    return map;
  }

}