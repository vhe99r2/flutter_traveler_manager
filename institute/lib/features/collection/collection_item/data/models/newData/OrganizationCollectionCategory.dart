import 'dart:convert';

OrganizationCollectionCategory organizationCollectionCategoryFromJson(String str) => OrganizationCollectionCategory.fromJson(json.decode(str));
String organizationCollectionCategoryToJson(OrganizationCollectionCategory data) => json.encode(data.toJson());
class OrganizationCollectionCategory {
  OrganizationCollectionCategory({
      String? category,}){
    _category = category;
}

  OrganizationCollectionCategory.fromJson(dynamic json) {
    _category = json['category'];
  }
  String? _category;

  String? get category => _category;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['category'] = _category;
    return map;
  }

}