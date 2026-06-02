import 'dart:convert';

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
    String? imageLatitude,
    String? imageLongitude,
    bool? isImmersiveContent,
    double? locationBearing,
    bool? isSaveEnabled,
    bool? qrGeneration,
    bool? status,
    bool? isVideo,
    String? videoLink,
    String? createdAt,
    String? updatedAt,
    String? videoThumbnail,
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
    _isImmersiveContent = isImmersiveContent;
    _isSaveEnabled = isSaveEnabled;
    _qrGeneration = qrGeneration;
    _status = status;
    _isVideo=isVideo;
    _videoLink=videoLink;
    _createdAt = createdAt;
    _updatedAt = updatedAt;
    _videoThumbnail = videoThumbnail;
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
    _isImmersiveContent = json['is_immersive_content'];
    _locationBearing= json['location_bearing']??0.0; // Convert to double
    _isSaveEnabled = json['is_save_enabled'];
    _qrGeneration = json['qr_generation'];
    _status = json['status'];
    _isVideo = json['is_video'];
    _videoLink = json['video_link'];
    _createdAt = json['created_at'];
    _updatedAt = json['updated_at'];
    _videoThumbnail = json['video_thumbnail'];
  }
  num? _id;
  String? _imageLink;
  num? _organizationTmoSiteId;
  num? _imageOrder;
  String? _imageTitle;
  String? _description;
  String? _audioFileLink;
  bool? _isTitleImage;
  String? _imageLatitude;
  String? _imageLongitude;
  bool? _isImmersiveContent;
  double? _locationBearing; // Added for location bearing
  bool? _isSaveEnabled;
  bool? _qrGeneration;
  bool? _status;
  bool? _isVideo;
  String? _videoLink;
  String? _createdAt;
  String? _updatedAt;
  String? _videoThumbnail;

  num? get id => _id;
  String? get imageLink => _imageLink;
  num? get organizationTmoSiteId => _organizationTmoSiteId;
  num? get imageOrder => _imageOrder;
  String? get imageTitle => _imageTitle;
  String? get description => _description;
  String? get audioFileLink => _audioFileLink;
  bool? get isTitleImage => _isTitleImage;
  String? get imageLatitude => _imageLatitude;
  String? get imageLongitude => _imageLongitude;
  bool? get isImmersiveContent => _isImmersiveContent;
  double? get locationBearing => _locationBearing; // Getter for location bearing
  bool? get isSaveEnabled => _isSaveEnabled;
  bool? get qrGeneration => _qrGeneration;
  bool? get status => _status;
  bool? get isVideo => _isVideo;
  String? get videoLink => _videoLink;
  String? get createdAt => _createdAt;
  String? get updatedAt => _updatedAt;
  String? get videoThumbnail => _videoThumbnail;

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
    map['is_immersive_content'] = _isImmersiveContent;
    map['location_bearing'] = _locationBearing??0.0; // Add location bearing
    map['is_save_enabled'] = _isSaveEnabled;
    map['qr_generation'] = _qrGeneration;
    map['status'] = _status;
    map['is_video'] = _isVideo;
    map['video_link'] = _videoLink;
    map['created_at'] = _createdAt;
    map['updated_at'] = _updatedAt;
    map['video_thumbnail'] = _videoThumbnail;
    return map;
  }
}
