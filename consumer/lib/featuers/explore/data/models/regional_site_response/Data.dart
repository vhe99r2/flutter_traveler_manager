/// tmo_site_id : 1
/// photo_album_name : "my first site"
/// album_location : 2
/// organization_viewer : 3
/// organization_subcollection_id : 1
/// individual_user_price : null
/// created_by : 3
/// created_by_user : "ravi50@yopmail.com"
/// created_by_org : "tlgt"
/// organization_detail_id : 1
/// album_longitude : "76.804198"
/// album_latitude : "30.651214"
/// indoor_longitude : "76.804198"
/// indoor_latitude : "30.651214"
/// outdoor_longitude : null
/// qr_generation : 0
/// outdoor_latitude : null
/// image_id : 1
/// image_link : "https://testing-proj12.s3.us-east-1.amazonaws.com/tmo/uploads/collection/images/1/1756900262590-1000141816.jpg?X-Amz-Algorithm=AWS4-HMAC-SHA256&X-Amz-Content-Sha256=UNSIGNED-PAYLOAD&X-Amz-Credential=AKIA3FLDYMWCU23FIRNF%2F20250909%2Fus-east-1%2Fs3%2Faws4_request&X-Amz-Date=20250909T095815Z&X-Amz-Expires=3600&X-Amz-Signature=2d6f80186d43f1d5a17afaaea170e53463a8c563104118da0c9981c44afe4cf4&X-Amz-SignedHeaders=host&x-amz-checksum-mode=ENABLED&x-id=GetObject"
/// is_title_image : 1
/// image_latitude : ""
/// image_longitude : ""
/// distance : "7.61 km"
/// created_by_organization_name : "tlgt"
/// is_immersive_content : 0
/// region_level_id : 1
/// payment_status : 1
/// payment_id : 1
/// is_free : 0

class Data {
  Data({
      num? tmoSiteId, 
      String? photoAlbumName, 
      num? albumLocation, 
      num? organizationViewer, 
      num? organizationSubcollectionId, 
      dynamic individualUserPrice, 
      num? createdBy, 
      String? createdByUser, 
      String? createdByOrg, 
      num? organizationDetailId, 
      String? albumLongitude, 
      String? albumLatitude, 
      String? indoorLongitude, 
      String? indoorLatitude, 
      dynamic outdoorLongitude, 
      num? qrGeneration, 
      dynamic outdoorLatitude, 
      num? imageId, 
      String? imageLink, 
      num? isTitleImage, 
      String? imageLatitude, 
      String? imageLongitude, 
      String? distance, 
      String? createdByOrganizationName, 
      num? isImmersiveContent, 
      num? regionLevelId, 
      num? paymentStatus, 
      num? paymentId, 
      num? isFree,}){
    _tmoSiteId = tmoSiteId;
    _photoAlbumName = photoAlbumName;
    _albumLocation = albumLocation;
    _organizationViewer = organizationViewer;
    _organizationSubcollectionId = organizationSubcollectionId;
    _individualUserPrice = individualUserPrice;
    _createdBy = createdBy;
    _createdByUser = createdByUser;
    _createdByOrg = createdByOrg;
    _organizationDetailId = organizationDetailId;
    _albumLongitude = albumLongitude;
    _albumLatitude = albumLatitude;
    _indoorLongitude = indoorLongitude;
    _indoorLatitude = indoorLatitude;
    _outdoorLongitude = outdoorLongitude;
    _qrGeneration = qrGeneration;
    _outdoorLatitude = outdoorLatitude;
    _imageId = imageId;
    _imageLink = imageLink;
    _isTitleImage = isTitleImage;
    _imageLatitude = imageLatitude;
    _imageLongitude = imageLongitude;
    _distance = distance;
    _createdByOrganizationName = createdByOrganizationName;
    _isImmersiveContent = isImmersiveContent;
    _regionLevelId = regionLevelId;
    _paymentStatus = paymentStatus;
    _paymentId = paymentId;
    _isFree = isFree;
}

  Data.fromJson(dynamic json) {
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
    _albumLongitude = json['album_longitude'];
    _albumLatitude = json['album_latitude'];
    _indoorLongitude = json['indoor_longitude'];
    _indoorLatitude = json['indoor_latitude'];
    _outdoorLongitude = json['outdoor_longitude'];
    _qrGeneration = json['qr_generation'];
    _outdoorLatitude = json['outdoor_latitude'];
    _imageId = json['image_id'];
    _imageLink = json['image_link'];
    _isTitleImage = json['is_title_image'];
    _imageLatitude = json['image_latitude'];
    _imageLongitude = json['image_longitude'];
    _distance = json['distance'];
    _createdByOrganizationName = json['created_by_organization_name'];
    _isImmersiveContent = json['is_immersive_content'];
    _regionLevelId = json['region_level_id'];
    _paymentStatus = json['payment_status'];
    _paymentId = json['payment_id'];
    _isFree = json['is_free'];
  }
  num? _tmoSiteId;
  String? _photoAlbumName;
  num? _albumLocation;
  num? _organizationViewer;
  num? _organizationSubcollectionId;
  dynamic _individualUserPrice;
  num? _createdBy;
  String? _createdByUser;
  String? _createdByOrg;
  num? _organizationDetailId;
  String? _albumLongitude;
  String? _albumLatitude;
  String? _indoorLongitude;
  String? _indoorLatitude;
  dynamic _outdoorLongitude;
  num? _qrGeneration;
  dynamic _outdoorLatitude;
  num? _imageId;
  String? _imageLink;
  num? _isTitleImage;
  String? _imageLatitude;
  String? _imageLongitude;
  String? _distance;
  String? _createdByOrganizationName;
  num? _isImmersiveContent;
  num? _regionLevelId;
  num? _paymentStatus;
  num? _paymentId;
  num? _isFree;
Data copyWith({  num? tmoSiteId,
  String? photoAlbumName,
  num? albumLocation,
  num? organizationViewer,
  num? organizationSubcollectionId,
  dynamic individualUserPrice,
  num? createdBy,
  String? createdByUser,
  String? createdByOrg,
  num? organizationDetailId,
  String? albumLongitude,
  String? albumLatitude,
  String? indoorLongitude,
  String? indoorLatitude,
  dynamic outdoorLongitude,
  num? qrGeneration,
  dynamic outdoorLatitude,
  num? imageId,
  String? imageLink,
  num? isTitleImage,
  String? imageLatitude,
  String? imageLongitude,
  String? distance,
  String? createdByOrganizationName,
  num? isImmersiveContent,
  num? regionLevelId,
  num? paymentStatus,
  num? paymentId,
  num? isFree,
}) => Data(  tmoSiteId: tmoSiteId ?? _tmoSiteId,
  photoAlbumName: photoAlbumName ?? _photoAlbumName,
  albumLocation: albumLocation ?? _albumLocation,
  organizationViewer: organizationViewer ?? _organizationViewer,
  organizationSubcollectionId: organizationSubcollectionId ?? _organizationSubcollectionId,
  individualUserPrice: individualUserPrice ?? _individualUserPrice,
  createdBy: createdBy ?? _createdBy,
  createdByUser: createdByUser ?? _createdByUser,
  createdByOrg: createdByOrg ?? _createdByOrg,
  organizationDetailId: organizationDetailId ?? _organizationDetailId,
  albumLongitude: albumLongitude ?? _albumLongitude,
  albumLatitude: albumLatitude ?? _albumLatitude,
  indoorLongitude: indoorLongitude ?? _indoorLongitude,
  indoorLatitude: indoorLatitude ?? _indoorLatitude,
  outdoorLongitude: outdoorLongitude ?? _outdoorLongitude,
  qrGeneration: qrGeneration ?? _qrGeneration,
  outdoorLatitude: outdoorLatitude ?? _outdoorLatitude,
  imageId: imageId ?? _imageId,
  imageLink: imageLink ?? _imageLink,
  isTitleImage: isTitleImage ?? _isTitleImage,
  imageLatitude: imageLatitude ?? _imageLatitude,
  imageLongitude: imageLongitude ?? _imageLongitude,
  distance: distance ?? _distance,
  createdByOrganizationName: createdByOrganizationName ?? _createdByOrganizationName,
  isImmersiveContent: isImmersiveContent ?? _isImmersiveContent,
  regionLevelId: regionLevelId ?? _regionLevelId,
  paymentStatus: paymentStatus ?? _paymentStatus,
  paymentId: paymentId ?? _paymentId,
  isFree: isFree ?? _isFree,
);
  num? get tmoSiteId => _tmoSiteId;
  String? get photoAlbumName => _photoAlbumName;
  num? get albumLocation => _albumLocation;
  num? get organizationViewer => _organizationViewer;
  num? get organizationSubcollectionId => _organizationSubcollectionId;
  dynamic get individualUserPrice => _individualUserPrice;
  num? get createdBy => _createdBy;
  String? get createdByUser => _createdByUser;
  String? get createdByOrg => _createdByOrg;
  num? get organizationDetailId => _organizationDetailId;
  String? get albumLongitude => _albumLongitude;
  String? get albumLatitude => _albumLatitude;
  String? get indoorLongitude => _indoorLongitude;
  String? get indoorLatitude => _indoorLatitude;
  dynamic get outdoorLongitude => _outdoorLongitude;
  num? get qrGeneration => _qrGeneration;
  dynamic get outdoorLatitude => _outdoorLatitude;
  num? get imageId => _imageId;
  String? get imageLink => _imageLink;
  num? get isTitleImage => _isTitleImage;
  String? get imageLatitude => _imageLatitude;
  String? get imageLongitude => _imageLongitude;
  String? get distance => _distance;
  String? get createdByOrganizationName => _createdByOrganizationName;
  num? get isImmersiveContent => _isImmersiveContent;
  num? get regionLevelId => _regionLevelId;
  num? get paymentStatus => _paymentStatus;
  num? get paymentId => _paymentId;
  num? get isFree => _isFree;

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
    map['album_longitude'] = _albumLongitude;
    map['album_latitude'] = _albumLatitude;
    map['indoor_longitude'] = _indoorLongitude;
    map['indoor_latitude'] = _indoorLatitude;
    map['outdoor_longitude'] = _outdoorLongitude;
    map['qr_generation'] = _qrGeneration;
    map['outdoor_latitude'] = _outdoorLatitude;
    map['image_id'] = _imageId;
    map['image_link'] = _imageLink;
    map['is_title_image'] = _isTitleImage;
    map['image_latitude'] = _imageLatitude;
    map['image_longitude'] = _imageLongitude;
    map['distance'] = _distance;
    map['created_by_organization_name'] = _createdByOrganizationName;
    map['is_immersive_content'] = _isImmersiveContent;
    map['region_level_id'] = _regionLevelId;
    map['payment_status'] = _paymentStatus;
    map['payment_id'] = _paymentId;
    map['is_free'] = _isFree;
    return map;
  }

}