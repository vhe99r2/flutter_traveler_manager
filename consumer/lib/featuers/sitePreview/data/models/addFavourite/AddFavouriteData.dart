import 'dart:convert';

AddFavouriteData dataFromJson(String str) => AddFavouriteData.fromJson(json.decode(str));
String dataToJson(AddFavouriteData data) => json.encode(data.toJson());
class AddFavouriteData {
  AddFavouriteData({
      num? id, 
      num? organizationTmoSiteId, 
      num? userId, 
      String? createdAt, 
      String? updatedAt,}){
    _id = id;
    _organizationTmoSiteId = organizationTmoSiteId;
    _userId = userId;
    _createdAt = createdAt;
    _updatedAt = updatedAt;
}

  AddFavouriteData.fromJson(dynamic json) {
    _id = json['id'];
    _organizationTmoSiteId = json['organization_tmo_site_id'];
    _userId = json['user_id'];
    _createdAt = json['created_at'];
    _updatedAt = json['updated_at'];
  }
  num? _id;
  num? _organizationTmoSiteId;
  num? _userId;
  String? _createdAt;
  String? _updatedAt;

  num? get id => _id;
  num? get organizationTmoSiteId => _organizationTmoSiteId;
  num? get userId => _userId;
  String? get createdAt => _createdAt;
  String? get updatedAt => _updatedAt;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = _id;
    map['organization_tmo_site_id'] = _organizationTmoSiteId;
    map['user_id'] = _userId;
    map['created_at'] = _createdAt;
    map['updated_at'] = _updatedAt;
    return map;
  }

}