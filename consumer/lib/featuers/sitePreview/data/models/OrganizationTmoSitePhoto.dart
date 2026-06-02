import 'dart:convert';
import 'dart:core';

OrganizationTmoSitePhoto organizationTmoSitePhotoFromJson(String str) =>
    OrganizationTmoSitePhoto.fromJson(json.decode(str));
String organizationTmoSitePhotoToJson(OrganizationTmoSitePhoto data) =>
    json.encode(data.toJson());

class OrganizationTmoSitePhoto {
  OrganizationTmoSitePhoto({
    num? id,
    String? imageLink,
    num? organizationTmoSiteId,
    num? imageOrder,
    String? imageTitle,
    String? description,
    String? audioFileLink,
    bool? isTitleImage,
    num? imageLatitude,
    num? imageLongitude,
    bool? isImmersiveContent,
    bool? isSaveEnabled,
    bool? qrGeneration,
    bool? status,
    bool? isVideo,
    String? videoLink,
    String? createdAt,
    String? updatedAt,
    bool? isLastPhoto,
    double? locationBearing,
    PhotoToSave? photoToSave,
    String? thumbnail,

  }) {
    _id = id;
    _imageLink = imageLink;
    _organizationTmoSiteId = organizationTmoSiteId;
    _imageOrder = imageOrder;
    _imageTitle = imageTitle;
    _description = description;
    _audioFileLink = audioFileLink;
    _isTitleImage = isTitleImage;
    _imageLatitude = imageLatitude;
    _imageLongitude = imageLongitude;
    _isSaveEnabled = isSaveEnabled;
    _qrGeneration = qrGeneration;
    _isImmersiveContent = isImmersiveContent;
    _status = status;
    _isVideo = isVideo;
    _videoLink = videoLink;
    _createdAt = createdAt;
    _updatedAt = updatedAt;
    _isLastPhoto = isLastPhoto;
    _locationBearing = locationBearing;
    _photoToSave = photoToSave;
    _thumbnail = thumbnail;
  }

  OrganizationTmoSitePhoto.fromJson(dynamic json) {
    _id = json['id'];
    _imageLink = json['image_link'];
    _organizationTmoSiteId = json['organization_tmo_site_id'];
    _imageOrder = json['image_order'];
    _imageTitle = json['image_title'];
    _description = json['description'];
    _audioFileLink = json['audio_file_link'];
    _isTitleImage = json['is_title_image'];
    _imageLatitude = json['image_latitude'];
    _imageLongitude = json['image_longitude'];
    _isSaveEnabled = json['is_save_enabled'];
    _qrGeneration = json['qr_generation'];
    _isImmersiveContent = json['is_immersive_content'];
    _status = json['status'];
    _isVideo = json['is_video'];
    _videoLink = json['video_link'];
    _createdAt = json['created_at'];
    _updatedAt = json['updated_at'];
    _isLastPhoto = json['is_last_photo'];
    _locationBearing = json['location_bearing'];
    _thumbnail = json['thumbnail'];
    _photoToSave = json['photo_to_save'] != null
        ? PhotoToSave.fromJson(json['photo_to_save'])
        : null;

  }
  num? _id;
  String? _imageLink;
  num? _organizationTmoSiteId;
  num? _imageOrder;
  String? _imageTitle;
  String? _description;
  String? _audioFileLink;
  bool? _isTitleImage;
  dynamic _imageLatitude;
  dynamic _imageLongitude;
  bool? _isSaveEnabled;
  bool? _qrGeneration;
  bool? _isImmersiveContent;
  bool? _status;
  bool? _isVideo;
  String? _videoLink;
  String? _createdAt;
  String? _updatedAt;
  bool? _isLastPhoto;
  double? _locationBearing;
  String? _thumbnail;
  PhotoToSave? _photoToSave;

  num? get id => _id;
  String? get imageLink => _imageLink;
  num? get organizationTmoSiteId => _organizationTmoSiteId;
  num? get imageOrder => _imageOrder;
  String? get imageTitle => _imageTitle;
  String? get description => _description;
  String? get audioFileLink => _audioFileLink;
  bool? get isTitleImage => _isTitleImage;
  dynamic get imageLatitude => _imageLatitude;
  dynamic get imageLongitude => _imageLongitude;
  bool? get isSaveEnabled => _isSaveEnabled;
  bool? get qrGeneration => _qrGeneration;
  bool? get isImmersiveContent => _isImmersiveContent;
  bool? get status => _status;
  bool? get isVideo => _isVideo;
  String? get videoLink => _videoLink;
  String? get createdAt => _createdAt;
  String? get updatedAt => _updatedAt;
  bool? get isLastPhoto => _isLastPhoto;
  double? get locationBearing => _locationBearing;
  PhotoToSave? get photoToSave => _photoToSave;
  String? get thumbnail => _thumbnail;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = _id;
    map['image_link'] = _imageLink;
    map['organization_tmo_site_id'] = _organizationTmoSiteId;
    map['image_order'] = _imageOrder;
    map['image_title'] = _imageTitle;
    map['description'] = _description;
    map['audio_file_link'] = _audioFileLink;
    map['is_title_image'] = _isTitleImage;
    map['image_latitude'] = _imageLatitude;
    map['image_longitude'] = _imageLongitude;
    map['is_save_enabled'] = _isSaveEnabled;
    map['qr_generation'] = _qrGeneration;
    map['is_immersive_content'] = _isImmersiveContent;
    map['status'] = _status;
    map['is_video'] = _isVideo;
    map['video_link'] = _videoLink;
    map['created_at'] = _createdAt;
    map['updated_at'] = _updatedAt;
    map['is_last_photo'] = _isLastPhoto;
    map['location_bearing'] = _locationBearing;
    map['thumbnail'] = _thumbnail;
    if (_photoToSave != null) {
      map['photo_to_save'] = _photoToSave!.toJson();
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
