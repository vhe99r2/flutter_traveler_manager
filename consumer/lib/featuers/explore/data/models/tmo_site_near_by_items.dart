import 'dart:convert';

TmoSiteNearByItems itemsFromJson(String str) =>
    TmoSiteNearByItems.fromJson(json.decode(str));
String itemsToJson(TmoSiteNearByItems data) => json.encode(data.toJson());

class TmoSiteNearByItems {
  TmoSiteNearByItems({
    int? tmoSiteId,
    String? photoAlbumName,
    int? albumLocation,
    int? paymentStatus,
    int? organizationViewer,
    int? organizationSubcollectionId,
    int? individualUserPrice,
    int? createdBy,
    String? createdByUser,
    String? createdByOrg,
    int? organizationDetailId,
    String? longitude,
    String? latitude,
    int? imageId,
    String? imageLink,
    String? audioLink,
    int? isTitleImage,
    int? qrGeneration,
    dynamic imageLatitude,
    dynamic imageLongitude,
    String? distance,
    int? isFree,
    int? isImmersiveSite,
    int? paymentId,
  }) {
    _tmoSiteId = tmoSiteId;
    _photoAlbumName = photoAlbumName;
    _albumLocation = albumLocation;
    _paymentStatus = paymentStatus;
    _organizationViewer = organizationViewer;
    _organizationSubcollectionId = organizationSubcollectionId;
    _individualUserPrice = individualUserPrice;
    _createdBy = createdBy;
    _createdByUser = createdByUser;
    _createdByOrg = createdByOrg;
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
    _distance = distance;
    _isFree = isFree;
    _isImmersiveSite = isImmersiveSite;
    _paymentId = paymentId;
  }

  TmoSiteNearByItems.fromJson(dynamic json) {
    _tmoSiteId = json['tmo_site_id'];
    _photoAlbumName = json['photo_album_name'];
    _albumLocation = json['album_location'];
    _paymentStatus= json['payment_status'];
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
    _distance = json["distance"];
    _isTitleImage = json['is_title_image'];
    _qrGeneration=json['qr_generation'];
    _imageLatitude = json['image_latitude'];
    _imageLongitude = json['image_longitude'];
    _isFree = json['is_free'];
    _isImmersiveSite = json['is_immersive_content'];
    _paymentId = json['payment_id'];
  }

  int? _tmoSiteId;
  String? _photoAlbumName;
  int? _albumLocation;
  int? _paymentStatus;
  int? _organizationViewer;
  int? _organizationSubcollectionId;
  int? _individualUserPrice;
  int? _createdBy;
  String? _createdByUser;
  String? _createdByOrg;
  int? _organizationDetailId;
  String? _longitude;
  String? _latitude;
  int? _imageId;
  String? _imageLink;
  String? _audioLink;
  int? _isTitleImage;
  int? _qrGeneration;
  String? _distance;
  dynamic _imageLatitude;
  dynamic _imageLongitude;
  int? _isFree;
  int? _isImmersiveSite;
  int? _paymentId;

  int? get tmoSiteId => _tmoSiteId;

  String? get photoAlbumName => _photoAlbumName;

  int? get albumLocation => _albumLocation;
  int? get paymentStatus => _paymentStatus;

  int? get organizationViewer => _organizationViewer;

  int? get organizationSubcollectionId => _organizationSubcollectionId;

  int? get individualUserPrice => _individualUserPrice;

  int? get createdBy => _createdBy;

  String? get createdByUser => _createdByUser;
  String? get createdByOrg => _createdByOrg;

  int? get organizationDetailId => _organizationDetailId;

  String? get longitude => _longitude;

  String? get latitude => _latitude;

  int? get imageId => _imageId;

  String? get imageLink => _imageLink;

  String? get audioLink => _audioLink;

  int? get isTitleImage => _isTitleImage;
  int? get qrGeneration=>_qrGeneration;
  int? get isFree=>_isFree;
  int? get isImmersiveSite=>_isImmersiveSite;
  dynamic get imageLatitude => _imageLatitude;
  int? get paymentId=>_paymentId;

  dynamic get imageLongitude => _imageLongitude;
  String? get distance => _distance;

     set paymentStatus(int? value) {
       _paymentStatus=value;
     }

     set tmoSiteId(int? value) {
       _tmoSiteId=value;
     }


  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['tmo_site_id'] = _tmoSiteId;
    map['photo_album_name'] = _photoAlbumName;
    map['album_location'] = _albumLocation;
    map['payment_status'] = _paymentStatus;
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
    map['qr_generation']=_qrGeneration;
    map['image_latitude'] = _imageLatitude;
    map['image_longitude'] = _imageLongitude;
    map["distance"] = _distance;
    map['is_free'] = _isFree;
    map['is_immersive_content'] = _isImmersiveSite;
    map['payment_id'] = _paymentId;
    return map;
  }
  TmoSiteNearByItems copyWith({
    int? tmoSiteId,
    String? photoAlbumName,
    int? albumLocation,
    int? paymentStatus,
    int? organizationViewer,
    int? organizationSubcollectionId,
    int? individualUserPrice,
    int? createdBy,
    String? createdByUser,
    String? createdByOrg,
    int? organizationDetailId,
    String? longitude,
    String? latitude,
    int? imageId,
    String? imageLink,
    String? audioLink,
    int? isTitleImage,
    int? qrGeneration,
    dynamic imageLatitude,
    dynamic imageLongitude,
    String? distance,
    int? isFree,
    int? isImmersiveSite,
    int? paymentId,
  }) {
    return TmoSiteNearByItems(
      tmoSiteId: tmoSiteId ?? this.tmoSiteId,
      photoAlbumName: photoAlbumName ?? this.photoAlbumName,
      albumLocation: albumLocation ?? this.albumLocation,
      paymentStatus: paymentStatus ?? this.paymentStatus,
      organizationViewer: organizationViewer ?? this.organizationViewer,
      organizationSubcollectionId: organizationSubcollectionId ?? this.organizationSubcollectionId,
      individualUserPrice: individualUserPrice ?? this.individualUserPrice,
      createdBy: createdBy ?? this.createdBy,
      createdByUser: createdByUser ?? this.createdByUser,
      createdByOrg: createdByOrg ?? this.createdByOrg,
      organizationDetailId: organizationDetailId ?? this.organizationDetailId,
      longitude: longitude ?? this.longitude,
      latitude: latitude ?? this.latitude,
      imageId: imageId ?? this.imageId,
      imageLink: imageLink ?? this.imageLink,
      audioLink: audioLink ?? this.audioLink,
      isTitleImage: isTitleImage ?? this.isTitleImage,
      qrGeneration: qrGeneration ?? this.qrGeneration,
      imageLatitude: imageLatitude ?? this.imageLatitude,
      imageLongitude: imageLongitude ?? this.imageLongitude,
      distance: distance ?? this.distance,
      isFree: isFree ?? this.isFree,
      isImmersiveSite: isImmersiveSite ?? this.isImmersiveSite,
      paymentId: paymentId ?? this.paymentId,
    );
  }

}
