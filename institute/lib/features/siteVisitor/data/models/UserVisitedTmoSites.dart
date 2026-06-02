



import 'user_email.dart';

class UserVisitedTmoSites {
  UserVisitedTmoSites({
      num? id, 
      num? organizationTmoSiteId, 
      num? userId, 
      String? createdAt, 
      String? updatedAt,
    UserEmail? user,}){
    _id = id;
    _organizationTmoSiteId = organizationTmoSiteId;
    _userId = userId;
    _createdAt = createdAt;
    _updatedAt = updatedAt;
    _user = user;
}

  UserVisitedTmoSites.fromJson(dynamic json) {
    _id = json['id'];
    _organizationTmoSiteId = json['organization_tmo_site_id'];
    _userId = json['user_id'];
    _createdAt = json['created_at'];
    _updatedAt = json['updated_at'];
    _user = json['user'] != null ? UserEmail.fromJson(json['user']) : null;
  }
  num? _id;
  num? _organizationTmoSiteId;
  num? _userId;
  String? _createdAt;
  String? _updatedAt;
  UserEmail? _user;
UserVisitedTmoSites copyWith({  num? id,
  num? organizationTmoSiteId,
  num? userId,
  String? createdAt,
  String? updatedAt,
  UserEmail? user,
}) => UserVisitedTmoSites(  id: id ?? _id,
  organizationTmoSiteId: organizationTmoSiteId ?? _organizationTmoSiteId,
  userId: userId ?? _userId,
  createdAt: createdAt ?? _createdAt,
  updatedAt: updatedAt ?? _updatedAt,
  user: user ?? _user,
);
  num? get id => _id;
  num? get organizationTmoSiteId => _organizationTmoSiteId;
  num? get userId => _userId;
  String? get createdAt => _createdAt;
  String? get updatedAt => _updatedAt;
  UserEmail? get user => _user;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = _id;
    map['organization_tmo_site_id'] = _organizationTmoSiteId;
    map['user_id'] = _userId;
    map['created_at'] = _createdAt;
    map['updated_at'] = _updatedAt;
    if (_user != null) {
      map['user'] = _user?.toJson();
    }
    return map;
  }

}