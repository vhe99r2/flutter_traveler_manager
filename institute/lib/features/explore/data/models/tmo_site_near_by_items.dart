import 'dart:convert';

TmoSiteNearByItems itemsFromJson(String str) => TmoSiteNearByItems.fromJson(json.decode(str));
String itemsToJson(TmoSiteNearByItems data) => json.encode(data.toJson());

class TmoSiteNearByItems {
  TmoSiteNearByItems({
    num? tmoSiteId,
    String? photoAlbumName,
    int? albumLocation,
    num? organizationViewer,
    num? organizationSubcollectionId,
    num? individualUserPrice,
    num? createdBy,
    String? createdByUser,
    String? createdByOrg,
    num? organizationDetailId,
    String? longitude,
    String? latitude,
    num? imageId,
    String? imageLink,
    String? audioLink,
    num? isTitleImage,
    num? qrGeneration,
    dynamic imageLatitude,
    dynamic imageLongitude,
    String? distance,
    int? isImmersiveSite,

  }) {
    _tmoSiteId = tmoSiteId;
    _photoAlbumName = photoAlbumName;
    _albumLocation = albumLocation;
    _organizationViewer = organizationViewer;
    _organizationSubcollectionId = organizationSubcollectionId;
    _individualUserPrice = individualUserPrice;
    _createdBy = createdBy;
    _createdByUser = createdByUser;
    _createdByOrg=createdByOrg;
    _organizationDetailId = organizationDetailId;
    _longitude = longitude;
    _latitude = latitude;
    _imageId = imageId;
    _imageLink = imageLink;
    _audioLink = audioLink;
    _isTitleImage = isTitleImage;
    _qrGeneration=qrGeneration;
    _imageLatitude = imageLatitude;
    _imageLongitude = imageLongitude;
    _distance=distance;
    _isImmersiveSite = isImmersiveSite;
  }

  TmoSiteNearByItems.fromJson(dynamic json) {
    _tmoSiteId = json['tmo_site_id'];
    _photoAlbumName = json['photo_album_name'];
    _albumLocation = json['album_location'];
    _organizationViewer = json['organization_viewer'];
    _organizationSubcollectionId = json['organization_subcollection_id'];
    _individualUserPrice = json['individual_user_price'];
    _createdBy = json['created_by'];
    _createdByUser = json['created_by_user'];
    _createdByOrg = json['created_by_org'];
    _organizationDetailId = json['organization_detail_id'];
    _longitude = json['album_longitude'];
    _latitude = json['album_latitude'];
    _imageId = json['image_id'];
    _imageLink = json['image_link'];
    _audioLink = json['audio_link'];
    _isTitleImage = json['is_title_image'];
    _qrGeneration=json['qr_generation'];
    _imageLatitude = json['image_latitude'];
    _imageLongitude = json['image_longitude'];
    _distance=json["distance"];
    _isImmersiveSite = json['is_immersive_content'];
  }

  num? _tmoSiteId;
  String? _photoAlbumName;
  int? _albumLocation;
  num? _organizationViewer;
  num? _organizationSubcollectionId;
  num? _individualUserPrice;
  num? _createdBy;
  String? _createdByUser;
  String? _createdByOrg;
  num? _organizationDetailId;
  String? _longitude;
  String? _latitude;
  num? _imageId;
  String? _imageLink;
  String? _audioLink;
  String? _distance;
  num? _isTitleImage;
  num? _qrGeneration;
  dynamic _imageLatitude;
  dynamic _imageLongitude;
  int? _isImmersiveSite;

  num? get tmoSiteId => _tmoSiteId;

  String? get photoAlbumName => _photoAlbumName;

  int? get albumLocation => _albumLocation;

  num? get organizationViewer => _organizationViewer;

  num? get organizationSubcollectionId => _organizationSubcollectionId;

  num? get individualUserPrice => _individualUserPrice;

  num? get createdBy => _createdBy;

  String? get createdByUser => _createdByUser;
  String? get createdByOrg=> _createdByOrg;

  num? get organizationDetailId => _organizationDetailId;

  String? get longitude => _longitude;

  String? get latitude => _latitude;

  num? get imageId => _imageId;

  String? get imageLink => _imageLink;

  String? get audioLink => _audioLink;

  num? get isTitleImage => _isTitleImage;
  num? get qrGeneration=>_qrGeneration;
  int? get isImmersiveSite => _isImmersiveSite;

  dynamic get imageLatitude => _imageLatitude;

  dynamic get imageLongitude => _imageLongitude;
  String? get distance=>_distance;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['tmo_site_id'] = _tmoSiteId;
    map['photo_album_name'] = _photoAlbumName;
    map['album_location'] = _albumLocation;
    map['organization_viewer'] = _organizationViewer;
    map['organization_subcollection_id'] = _organizationSubcollectionId;
    map['individual_user_price'] = _individualUserPrice;
    map['created_by'] = _createdBy;
    map['created_by_user'] = _createdByUser;
    map['created_by_org'] = _createdByOrg;
    map['organization_detail_id'] = _organizationDetailId;
    map['album_longitude'] = _longitude;
    map['album_latitude'] = _latitude;
    map['image_id'] = _imageId;
    map['image_link'] = _imageLink;
    map['audio_link'] = _audioLink;
    map['is_title_image'] = _isTitleImage;
    map['qr_generation'] = _qrGeneration;
    map['image_latitude'] = _imageLatitude;
    map['image_longitude'] = _imageLongitude;
    map["distance"]=_distance;
    map["is_immersive_content"] = isImmersiveSite;
    return map;
  }
}
