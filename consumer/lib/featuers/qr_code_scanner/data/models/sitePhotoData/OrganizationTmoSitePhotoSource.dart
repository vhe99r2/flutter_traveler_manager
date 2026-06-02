/// id : 1555
/// organization_tmo_site_photo_id : 1647
/// image_source : 2
/// generated_id : 0
/// organization_collection_id : 45
/// image_repository_id : 1
/// created_at : "2025-03-20T10:17:02.567Z"
/// updated_at : "2025-03-20T10:17:02.567Z"
/// status : true

class OrganizationTmoSitePhotoSource {
  OrganizationTmoSitePhotoSource({
      num? id, 
      num? organizationTmoSitePhotoId, 
      num? imageSource, 
      num? generatedId, 
      num? organizationCollectionId, 
      num? imageRepositoryId, 
      String? createdAt, 
      String? updatedAt, 
      bool? status,}){
    _id = id;
    _organizationTmoSitePhotoId = organizationTmoSitePhotoId;
    _imageSource = imageSource;
    _generatedId = generatedId;
    _organizationCollectionId = organizationCollectionId;
    _imageRepositoryId = imageRepositoryId;
    _createdAt = createdAt;
    _updatedAt = updatedAt;
    _status = status;
}

  OrganizationTmoSitePhotoSource.fromJson(dynamic json) {
    _id = json['id'];
    _organizationTmoSitePhotoId = json['organization_tmo_site_photo_id'];
    _imageSource = json['image_source'];
    _generatedId = json['generated_id'];
    _organizationCollectionId = json['organization_collection_id'];
    _imageRepositoryId = json['image_repository_id'];
    _createdAt = json['created_at'];
    _updatedAt = json['updated_at'];
    _status = json['status'];
  }
  num? _id;
  num? _organizationTmoSitePhotoId;
  num? _imageSource;
  num? _generatedId;
  num? _organizationCollectionId;
  num? _imageRepositoryId;
  String? _createdAt;
  String? _updatedAt;
  bool? _status;
OrganizationTmoSitePhotoSource copyWith({  num? id,
  num? organizationTmoSitePhotoId,
  num? imageSource,
  num? generatedId,
  num? organizationCollectionId,
  num? imageRepositoryId,
  String? createdAt,
  String? updatedAt,
  bool? status,
}) => OrganizationTmoSitePhotoSource(  id: id ?? _id,
  organizationTmoSitePhotoId: organizationTmoSitePhotoId ?? _organizationTmoSitePhotoId,
  imageSource: imageSource ?? _imageSource,
  generatedId: generatedId ?? _generatedId,
  organizationCollectionId: organizationCollectionId ?? _organizationCollectionId,
  imageRepositoryId: imageRepositoryId ?? _imageRepositoryId,
  createdAt: createdAt ?? _createdAt,
  updatedAt: updatedAt ?? _updatedAt,
  status: status ?? _status,
);
  num? get id => _id;
  num? get organizationTmoSitePhotoId => _organizationTmoSitePhotoId;
  num? get imageSource => _imageSource;
  num? get generatedId => _generatedId;
  num? get organizationCollectionId => _organizationCollectionId;
  num? get imageRepositoryId => _imageRepositoryId;
  String? get createdAt => _createdAt;
  String? get updatedAt => _updatedAt;
  bool? get status => _status;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = _id;
    map['organization_tmo_site_photo_id'] = _organizationTmoSitePhotoId;
    map['image_source'] = _imageSource;
    map['generated_id'] = _generatedId;
    map['organization_collection_id'] = _organizationCollectionId;
    map['image_repository_id'] = _imageRepositoryId;
    map['created_at'] = _createdAt;
    map['updated_at'] = _updatedAt;
    map['status'] = _status;
    return map;
  }

}