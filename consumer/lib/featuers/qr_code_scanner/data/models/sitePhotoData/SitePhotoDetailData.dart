import 'OrganizationTmoSite.dart';
import 'OrganizationTmoSitePhotoSource.dart';

/// id : 1647
/// image_link : "https://testing-proj12.s3.us-east-1.amazonaws.com/tmo/uploads/collection/objects3d/model2024-12-23T08-16-03.glb?X-Amz-Algorithm=AWS4-HMAC-SHA256&X-Amz-Content-Sha256=UNSIGNED-PAYLOAD&X-Amz-Credential=AKIA3FLDYMWCU23FIRNF%2F20250304%2Fus-east-1%2Fs3%2Faws4_request&X-Amz-Date=20250304T101441Z&X-Amz-Expires=3600&X-Amz-Signature=e61436c887ecf3ffa7147640cd4c280af67875345c00d2e66dc66f785e19d372&X-Amz-SignedHeaders=host&x-amz-checksum-mode=ENABLED&x-id=GetObject"
/// is_video : false
/// video_id : null
/// organization_tmo_site_id : 364
/// collection_id : 45
/// image_order : 2
/// collection_photo_id : 364
/// image_title : "Media Item 2"
/// description : "sdfdf"
/// audio_file_link : null
/// is_title_image : false
/// image_latitude : ""
/// image_longitude : ""
/// location : "df"
/// people : "dsfd"
/// objects : "df"
/// themes : "df"
/// is_save_enabled : true
/// qr_generation : true
/// status : true
/// created_at : "2025-03-20T10:17:02.597Z"
/// updated_at : "2025-03-20T10:17:02.597Z"
/// object_image_id : 45
/// organizationTmoSite : {"id":364,"photo_album_name":"Test 3D video","album_location":true,"organization_viewer":3,"organization_subcollection_id":1,"individual_user_price":null,"small_group_price":null,"large_group_price":null,"created_by":154,"organization_detail_id":95,"multilingual":true,"thankyou_message":"Thanks","album_description":"Thest","downloadable_message":"Thanks","is_draft":false,"status":true,"status_type":1,"created_at":"2025-03-04T10:16:27.000Z","updated_at":"2025-03-20T10:17:29.956Z","is_free":false,"content_type":"STANDARD","distance_type":"STANDARD"}
/// OrganizationTmoSitePhotoSource : [{"id":1555,"organization_tmo_site_photo_id":1647,"image_source":2,"generated_id":0,"organization_collection_id":45,"image_repository_id":1,"created_at":"2025-03-20T10:17:02.567Z","updated_at":"2025-03-20T10:17:02.567Z","status":true}]

class SitePhotoDetailData {
  SitePhotoDetailData({
      num? id, 
      String? imageLink, 
      bool? isVideo, 
      dynamic videoId, 
      num? organizationTmoSiteId, 
      num? collectionId, 
      num? imageOrder, 
      num? collectionPhotoId, 
      String? imageTitle, 
      String? description, 
      dynamic audioFileLink, 
      bool? isTitleImage, 
      String? imageLatitude, 
      String? imageLongitude, 
      String? location, 
      String? people, 
      String? objects, 
      String? themes,
    bool? isImmersiveContent,
      bool? isSaveEnabled, 
      bool? qrGeneration, 
      bool? status, 
      String? createdAt, 
      String? updatedAt, 
      num? objectImageId, 
      OrganizationTmoSite? organizationTmoSite, 
      List<OrganizationTmoSitePhotoSource>? organizationTmoSitePhotoSource,
    PhotoToSave? photoToSave,
  }){
    _id = id;
    _imageLink = imageLink;
    _isVideo = isVideo;
    _videoId = videoId;
    _organizationTmoSiteId = organizationTmoSiteId;
    _collectionId = collectionId;
    _imageOrder = imageOrder;
    _collectionPhotoId = collectionPhotoId;
    _imageTitle = imageTitle;
    _description = description;
    _audioFileLink = audioFileLink;
    _isTitleImage = isTitleImage;
    _imageLatitude = imageLatitude;
    _imageLongitude = imageLongitude;
    _location = location;
    _people = people;
    _objects = objects;
    _themes = themes;
    _isSaveEnabled = isSaveEnabled;
    _qrGeneration = qrGeneration;
    _isImmersiveContent = isImmersiveContent;
    _status = status;
    _createdAt = createdAt;
    _updatedAt = updatedAt;
    _objectImageId = objectImageId;
    _organizationTmoSite = organizationTmoSite;
    _organizationTmoSitePhotoSource = organizationTmoSitePhotoSource;
    _photoToSave = photoToSave;
}

  SitePhotoDetailData.fromJson(dynamic json) {
    _id = json['id'];
    _imageLink = json['image_link'];
    _isVideo = json['is_video'];
    _videoId = json['video_id'];
    _organizationTmoSiteId = json['organization_tmo_site_id'];
    _collectionId = json['collection_id'];
    _imageOrder = json['image_order'];
    _collectionPhotoId = json['collection_photo_id'];
    _imageTitle = json['image_title'];
    _description = json['description'];
    _audioFileLink = json['audio_file_link'];
    _isTitleImage = json['is_title_image'];
    _imageLatitude = json['image_latitude'];
    _imageLongitude = json['image_longitude'];
    _location = json['location'];
    _people = json['people'];
    _objects = json['objects'];
    _themes = json['themes'];
    _isSaveEnabled = json['is_save_enabled'];
    _qrGeneration = json['qr_generation'];
    _isImmersiveContent = json['is_immersive_content'];
    _status = json['status'];
    _createdAt = json['created_at'];
    _updatedAt = json['updated_at'];
    _objectImageId = json['object_image_id'];
    _photoToSave = json['photo_to_save'] != null ? PhotoToSave.fromJson(json['photo_to_save']) : null;
    _organizationTmoSite = json['organizationTmoSite'] != null ? OrganizationTmoSite.fromJson(json['organizationTmoSite']) : null;
    if (json['OrganizationTmoSitePhotoSource'] != null) {
      _organizationTmoSitePhotoSource = [];
      json['OrganizationTmoSitePhotoSource'].forEach((v) {
        _organizationTmoSitePhotoSource?.add(OrganizationTmoSitePhotoSource.fromJson(v));
      });
    }
  }
  num? _id;
  String? _imageLink;
  bool? _isVideo;
  dynamic _videoId;
  num? _organizationTmoSiteId;
  num? _collectionId;
  num? _imageOrder;
  num? _collectionPhotoId;
  String? _imageTitle;
  String? _description;
  dynamic _audioFileLink;
  bool? _isTitleImage;
  String? _imageLatitude;
  String? _imageLongitude;
  String? _location;
  String? _people;
  String? _objects;
  String? _themes;
  bool? _isSaveEnabled;
  bool? _qrGeneration;
  bool? _isImmersiveContent;
  bool? _status;
  String? _createdAt;
  String? _updatedAt;
  num? _objectImageId;
  OrganizationTmoSite? _organizationTmoSite;
  List<OrganizationTmoSitePhotoSource>? _organizationTmoSitePhotoSource;
  PhotoToSave? _photoToSave;

  SitePhotoDetailData copyWith({  num? id,
  String? imageLink,
  bool? isVideo,
  dynamic videoId,
  num? organizationTmoSiteId,
  num? collectionId,
  num? imageOrder,
  num? collectionPhotoId,
  String? imageTitle,
  String? description,
  dynamic audioFileLink,
  bool? isTitleImage,
  String? imageLatitude,
  String? imageLongitude,
  String? location,
  String? people,
  String? objects,
  String? themes,
  bool? isSaveEnabled,
  bool? qrGeneration,
    bool? isImmersiveContent,
  bool? status,
  String? createdAt,
  String? updatedAt,
  num? objectImageId,
  OrganizationTmoSite? organizationTmoSite,
  List<OrganizationTmoSitePhotoSource>? organizationTmoSitePhotoSource,
    PhotoToSave? photoToSave,
}) => SitePhotoDetailData(  id: id ?? _id,
  imageLink: imageLink ?? _imageLink,
  isVideo: isVideo ?? _isVideo,
  videoId: videoId ?? _videoId,
  organizationTmoSiteId: organizationTmoSiteId ?? _organizationTmoSiteId,
  collectionId: collectionId ?? _collectionId,
  imageOrder: imageOrder ?? _imageOrder,
  collectionPhotoId: collectionPhotoId ?? _collectionPhotoId,
  imageTitle: imageTitle ?? _imageTitle,
  description: description ?? _description,
  audioFileLink: audioFileLink ?? _audioFileLink,
  isTitleImage: isTitleImage ?? _isTitleImage,
  imageLatitude: imageLatitude ?? _imageLatitude,
  imageLongitude: imageLongitude ?? _imageLongitude,
  location: location ?? _location,
  people: people ?? _people,
  objects: objects ?? _objects,
  themes: themes ?? _themes,
  isSaveEnabled: isSaveEnabled ?? _isSaveEnabled,
  qrGeneration: qrGeneration ?? _qrGeneration,
  isImmersiveContent: isImmersiveContent ?? _isImmersiveContent,
  status: status ?? _status,
  createdAt: createdAt ?? _createdAt,
  updatedAt: updatedAt ?? _updatedAt,
  objectImageId: objectImageId ?? _objectImageId,

  organizationTmoSite: organizationTmoSite ?? _organizationTmoSite,
  organizationTmoSitePhotoSource: organizationTmoSitePhotoSource ?? _organizationTmoSitePhotoSource,
    photoToSave: photoToSave ?? _photoToSave,

  );
  num? get id => _id;
  String? get imageLink => _imageLink;
  bool? get isVideo => _isVideo;
  dynamic get videoId => _videoId;
  num? get organizationTmoSiteId => _organizationTmoSiteId;
  num? get collectionId => _collectionId;
  num? get imageOrder => _imageOrder;
  num? get collectionPhotoId => _collectionPhotoId;
  String? get imageTitle => _imageTitle;
  String? get description => _description;
  dynamic get audioFileLink => _audioFileLink;
  bool? get isTitleImage => _isTitleImage;
  String? get imageLatitude => _imageLatitude;
  String? get imageLongitude => _imageLongitude;
  String? get location => _location;
  String? get people => _people;
  String? get objects => _objects;
  String? get themes => _themes;
  bool? get isSaveEnabled => _isSaveEnabled;
  bool? get qrGeneration => _qrGeneration;
  bool? get isImmersiveContent => _isImmersiveContent;
  bool? get status => _status;
  String? get createdAt => _createdAt;
  String? get updatedAt => _updatedAt;
  num? get objectImageId => _objectImageId;
  OrganizationTmoSite? get organizationTmoSite => _organizationTmoSite;
  List<OrganizationTmoSitePhotoSource>? get organizationTmoSitePhotoSource => _organizationTmoSitePhotoSource;
  PhotoToSave? get photoToSave => _photoToSave;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = _id;
    map['image_link'] = _imageLink;
    map['is_video'] = _isVideo;
    map['video_id'] = _videoId;
    map['organization_tmo_site_id'] = _organizationTmoSiteId;
    map['collection_id'] = _collectionId;
    map['image_order'] = _imageOrder;
    map['collection_photo_id'] = _collectionPhotoId;
    map['image_title'] = _imageTitle;
    map['description'] = _description;
    map['audio_file_link'] = _audioFileLink;
    map['is_title_image'] = _isTitleImage;
    map['image_latitude'] = _imageLatitude;
    map['image_longitude'] = _imageLongitude;
    map['location'] = _location;
    map['people'] = _people;
    map['objects'] = _objects;
    map['themes'] = _themes;
    map['is_save_enabled'] = _isSaveEnabled;
    map['qr_generation'] = _qrGeneration;
    map['is_immersive_content'] = _isImmersiveContent;
    map['status'] = _status;
    map['created_at'] = _createdAt;
    map['updated_at'] = _updatedAt;
    map['object_image_id'] = _objectImageId;
    if (_organizationTmoSite != null) {
      map['organizationTmoSite'] = _organizationTmoSite?.toJson();
    }
    if (_organizationTmoSitePhotoSource != null) {
      map['OrganizationTmoSitePhotoSource'] = _organizationTmoSitePhotoSource?.map((v) => v.toJson()).toList();
    }
    if (_photoToSave != null) {
      map['photo_to_save'] = _photoToSave?.toJson();
    }
    return map;
  }

}

class PhotoToSave {
  PhotoToSave({
    num? id,
    String? imageLink,
  }) {
    _id = id;
    _imageLink = imageLink;
  }

  PhotoToSave.fromJson(dynamic json) {
    _id = json['id'];
    _imageLink = json['image_link'];
  }

  num? _id;
  String? _imageLink;

  num? get id => _id;
  String? get imageLink => _imageLink;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = _id;
    map['image_link'] = _imageLink;
    return map;
  }
}
