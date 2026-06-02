import 'dart:convert';

OrganizationPermissionDataItems itemsFromJson(String str) =>
    OrganizationPermissionDataItems.fromJson(json.decode(str));
String itemsToJson(OrganizationPermissionDataItems data) =>
    json.encode(data.toJson());

class OrganizationPermissionDataItems {
  OrganizationPermissionDataItems({
    int? id,
    String? name,
  }) {
    _id = id;
    _name = name;
  }

  OrganizationPermissionDataItems.fromJson(dynamic json) {
    _id = json['id'];
    _name = json['name'];
  }
  int? _id;
  String? _name;

  int? get id => _id;
  String? get name => _name;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = _id;
    map['name'] = _name;

    return map;
  }
}
