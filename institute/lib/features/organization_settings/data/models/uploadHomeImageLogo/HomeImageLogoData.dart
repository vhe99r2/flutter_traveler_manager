/// id : 95
/// company_name : "talentelgia "
/// industry : "Technology"
/// entity_type : null
/// company_size : 2
/// primaryUseOfAppId : 1
/// organization_collection_size : 1
/// created_at : "2024-11-14T11:12:09.132Z"
/// updated_at : "2025-02-20T05:54:40.247Z"
/// user_id : 154
/// company_website : "www.talentlgia.com"
/// plan_id : null
/// organizationProductPlansId : 1
/// profile_image : null
/// bannerImage : null
/// home_screen_image : "image-d5b8.png"
/// logo_image : null
/// collection_size : "3058669"
/// sites_size : "0"
/// otherData_size : "0"
/// tmoPlansId : null

class HomeImageLogoData {
  HomeImageLogoData({
      num? id, 
      String? companyName, 
      String? industry, 
      dynamic entityType, 
      num? companySize, 
      num? primaryUseOfAppId, 
      num? organizationCollectionSize, 
      String? createdAt, 
      String? updatedAt, 
      num? userId, 
      String? companyWebsite, 
      dynamic planId, 
      num? organizationProductPlansId, 
      dynamic profileImage, 
      dynamic bannerImage, 
      String? homeScreenImage, 
      dynamic logoImage, 
      String? collectionSize, 
      String? sitesSize, 
      String? otherDataSize, 
      dynamic tmoPlansId,}){
    _id = id;
    _companyName = companyName;
    _industry = industry;
    _entityType = entityType;
    _companySize = companySize;
    _primaryUseOfAppId = primaryUseOfAppId;
    _organizationCollectionSize = organizationCollectionSize;
    _createdAt = createdAt;
    _updatedAt = updatedAt;
    _userId = userId;
    _companyWebsite = companyWebsite;
    _planId = planId;
    _organizationProductPlansId = organizationProductPlansId;
    _profileImage = profileImage;
    _bannerImage = bannerImage;
    _homeScreenImage = homeScreenImage;
    _logoImage = logoImage;
    _collectionSize = collectionSize;
    _sitesSize = sitesSize;
    _otherDataSize = otherDataSize;
    _tmoPlansId = tmoPlansId;
}

  HomeImageLogoData.fromJson(dynamic json) {
    _id = json['id'];
    _companyName = json['company_name'];
    _industry = json['industry'];
    _entityType = json['entity_type'];
    _companySize = json['company_size'];
    _primaryUseOfAppId = json['primaryUseOfAppId'];
    _organizationCollectionSize = json['organization_collection_size'];
    _createdAt = json['created_at'];
    _updatedAt = json['updated_at'];
    _userId = json['user_id'];
    _companyWebsite = json['company_website'];
    _planId = json['plan_id'];
    _organizationProductPlansId = json['organizationProductPlansId'];
    _profileImage = json['profile_image'];
    _bannerImage = json['bannerImage'];
    _homeScreenImage = json['home_screen_image'];
    _logoImage = json['logo_image'];
    _collectionSize = json['collection_size'];
    _sitesSize = json['sites_size'];
    _otherDataSize = json['otherData_size'];
    _tmoPlansId = json['tmoPlansId'];
  }
  num? _id;
  String? _companyName;
  String? _industry;
  dynamic _entityType;
  num? _companySize;
  num? _primaryUseOfAppId;
  num? _organizationCollectionSize;
  String? _createdAt;
  String? _updatedAt;
  num? _userId;
  String? _companyWebsite;
  dynamic _planId;
  num? _organizationProductPlansId;
  dynamic _profileImage;
  dynamic _bannerImage;
  String? _homeScreenImage;
  dynamic _logoImage;
  String? _collectionSize;
  String? _sitesSize;
  String? _otherDataSize;
  dynamic _tmoPlansId;
  HomeImageLogoData copyWith({  num? id,
  String? companyName,
  String? industry,
  dynamic entityType,
  num? companySize,
  num? primaryUseOfAppId,
  num? organizationCollectionSize,
  String? createdAt,
  String? updatedAt,
  num? userId,
  String? companyWebsite,
  dynamic planId,
  num? organizationProductPlansId,
  dynamic profileImage,
  dynamic bannerImage,
  String? homeScreenImage,
  dynamic logoImage,
  String? collectionSize,
  String? sitesSize,
  String? otherDataSize,
  dynamic tmoPlansId,
}) => HomeImageLogoData(  id: id ?? _id,
  companyName: companyName ?? _companyName,
  industry: industry ?? _industry,
  entityType: entityType ?? _entityType,
  companySize: companySize ?? _companySize,
  primaryUseOfAppId: primaryUseOfAppId ?? _primaryUseOfAppId,
  organizationCollectionSize: organizationCollectionSize ?? _organizationCollectionSize,
  createdAt: createdAt ?? _createdAt,
  updatedAt: updatedAt ?? _updatedAt,
  userId: userId ?? _userId,
  companyWebsite: companyWebsite ?? _companyWebsite,
  planId: planId ?? _planId,
  organizationProductPlansId: organizationProductPlansId ?? _organizationProductPlansId,
  profileImage: profileImage ?? _profileImage,
  bannerImage: bannerImage ?? _bannerImage,
  homeScreenImage: homeScreenImage ?? _homeScreenImage,
  logoImage: logoImage ?? _logoImage,
  collectionSize: collectionSize ?? _collectionSize,
  sitesSize: sitesSize ?? _sitesSize,
  otherDataSize: otherDataSize ?? _otherDataSize,
  tmoPlansId: tmoPlansId ?? _tmoPlansId,
);
  num? get id => _id;
  String? get companyName => _companyName;
  String? get industry => _industry;
  dynamic get entityType => _entityType;
  num? get companySize => _companySize;
  num? get primaryUseOfAppId => _primaryUseOfAppId;
  num? get organizationCollectionSize => _organizationCollectionSize;
  String? get createdAt => _createdAt;
  String? get updatedAt => _updatedAt;
  num? get userId => _userId;
  String? get companyWebsite => _companyWebsite;
  dynamic get planId => _planId;
  num? get organizationProductPlansId => _organizationProductPlansId;
  dynamic get profileImage => _profileImage;
  dynamic get bannerImage => _bannerImage;
  String? get homeScreenImage => _homeScreenImage;
  dynamic get logoImage => _logoImage;
  String? get collectionSize => _collectionSize;
  String? get sitesSize => _sitesSize;
  String? get otherDataSize => _otherDataSize;
  dynamic get tmoPlansId => _tmoPlansId;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = _id;
    map['company_name'] = _companyName;
    map['industry'] = _industry;
    map['entity_type'] = _entityType;
    map['company_size'] = _companySize;
    map['primaryUseOfAppId'] = _primaryUseOfAppId;
    map['organization_collection_size'] = _organizationCollectionSize;
    map['created_at'] = _createdAt;
    map['updated_at'] = _updatedAt;
    map['user_id'] = _userId;
    map['company_website'] = _companyWebsite;
    map['plan_id'] = _planId;
    map['organizationProductPlansId'] = _organizationProductPlansId;
    map['profile_image'] = _profileImage;
    map['bannerImage'] = _bannerImage;
    map['home_screen_image'] = _homeScreenImage;
    map['logo_image'] = _logoImage;
    map['collection_size'] = _collectionSize;
    map['sites_size'] = _sitesSize;
    map['otherData_size'] = _otherDataSize;
    map['tmoPlansId'] = _tmoPlansId;
    return map;
  }

}