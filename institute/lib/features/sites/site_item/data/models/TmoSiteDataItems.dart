import 'dart:convert';

TmoSiteDataItems itemsFromJson(String str) =>
    TmoSiteDataItems.fromJson(json.decode(str));

String itemsToJson(TmoSiteDataItems data) => json.encode(data.toJson());

class TmoSiteDataItems {
  TmoSiteDataItems({
    int? tmoSiteId,
    String? statusType,
    String? organizationName,
    String? mainImage,
    String? longitude,
    String? latitude,
    String? indoorLatitude,
    String? indoorLongitude,
    String? outdoorLatitude,
    String? outdoorLongitude,
    num? imageCount,
    String? photoAlbumName,
    String? siteAddress,
    int? albumLocation,
    bool? isDraft,
    num? organizationViewer,
    num? organizationSubcollectionId,
    num? individualUserPrice,
    num? smallGroupPrice,
    num? largeGroupPrice,
    num? createdBy,
    num? organizationDetailId,
    bool? multilingual,
    String? thankyouMessage,
    dynamic albumDescription,
    String? downloadableMessage,
    bool? status,
    bool? isChildSite,
    String? contentType,
    String? imageLink,
    String? audioLink,
    num? isTitleImage,
    String? createdAt,
    String? updatedAt,
    bool? isFree,
    String? distance,
    num? adultPrice,
    num? childPrice,
    bool? isThisChildSite,
    num? parentSiteId,
  }) {
    _tmoSiteId = tmoSiteId;
    _statusType = statusType;
    _organizationName = organizationName;
    _mainImage = mainImage;
    _imageCount = imageCount;
    _photoAlbumName = photoAlbumName;
    _albumLocation = albumLocation;
    _longitude = longitude;
    _latitude = latitude;
    _indoorLatitude = indoorLatitude;
    _indoorLongitude = indoorLongitude;
    _outdoorLatitude = outdoorLatitude;
    _outdoorLongitude = outdoorLongitude;
    _organizationViewer = organizationViewer;
    _organizationSubcollectionId = organizationSubcollectionId;
    _individualUserPrice = individualUserPrice;
    _smallGroupPrice = smallGroupPrice;
    _largeGroupPrice = largeGroupPrice;
    _createdBy = createdBy;
    _organizationDetailId = organizationDetailId;
    _multilingual = multilingual;
    _thankyouMessage = thankyouMessage;
    _albumDescription = albumDescription;
    _downloadableMessage = downloadableMessage;
    _status = status;
    _isDraft=isDraft;
    _imageLink = imageLink;
    _audioLink = audioLink;
    _isTitleImage = isTitleImage;
    _statusType = statusType;
    _createdAt = createdAt;
    _updatedAt = updatedAt;
    _isFree = isFree;
    _distance=distance;
    _adultPrice = adultPrice;
    _childPrice = childPrice;
    _isChildSite = isChildSite;
    _isThisChildSite = isThisChildSite;
    _parentSiteId = parentSiteId;
  }

  TmoSiteDataItems.fromJson(dynamic json) {
    _tmoSiteId = json['tmo_site_id'] ?? json['tmo_site_Id'];
    _statusType = json['statusType'];
    _organizationName = json['organization_name'];
    _mainImage = json['mainImage'];
    _imageCount = json['imageCount'];
    _photoAlbumName = json['photo_album_name'];
    _siteAddress = json['site_address'];
    _albumLocation = json['album_location'];
    _longitude = json['album_longitude'];
    _latitude = json['album_latitude'];
    _indoorLatitude = json['indoor_latitude'];
    _indoorLongitude = json['indoor_longitude'];
    _outdoorLatitude = json['outdoor_latitude'];
    _outdoorLongitude = json['outdoor_longitude'];
    _organizationViewer = json['organization_viewer'];
    _organizationSubcollectionId = json['organization_subcollection_id'];
    _individualUserPrice = json['individual_user_price'];
    _smallGroupPrice = json['small_group_price'];
    _largeGroupPrice = json['large_group_price'];
    _createdBy = json['created_by'];
    _organizationDetailId = json['organization_detail_id'];
    _multilingual = json['multilingual'];
    _thankyouMessage = json['thankyou_message'];
    _albumDescription = json['album_description'];
    _downloadableMessage = json['downloadable_message'];
    _status = json['status'];
    _isDraft = json['is_draft'];
    _isChildSite = json['isChildSite'];
    _contentType= json['content_type'];
    _imageLink = json['image_link'];
    _audioLink = json['audio_link'];
    _isTitleImage = json['is_title_image'];
    _createdAt = json['created_at'];
    _updatedAt = json['updated_at'];
    _isFree = json['is_free'];
    _distance=json["distance"];
    _adultPrice=json["adult_price"];
    _childPrice=json["child_price"];
    _isThisChildSite=json["is_child_site"];
    _parentSiteId = json["parent_site_id"];

  }

  int? _tmoSiteId;
  String? _statusType;
  String? _organizationName;
  String? _mainImage;
  num? _imageCount;
  String? _photoAlbumName;
  String? _siteAddress;
  String? _longitude;
  String? _latitude;
  String? _indoorLatitude;
  String? _indoorLongitude;
  String? _outdoorLatitude;
  String? _outdoorLongitude;
  int? _albumLocation;
  num? _organizationViewer;
  num? _organizationSubcollectionId;
  num? _individualUserPrice;
  num? _smallGroupPrice;
  num? _largeGroupPrice;
  num? _createdBy;
  num? _organizationDetailId;
  bool? _multilingual;
  bool? _isDraft;
  bool? _isChildSite;
  String? _contentType;
  String? _thankyouMessage;
  dynamic _albumDescription;
  String? _downloadableMessage;
  bool? _status;
  String? _imageLink;
  String? _audioLink;
  num? _isTitleImage;
  String? _createdAt;
  String? _updatedAt;
  bool? _isFree;
  String? _distance;
  num? _adultPrice;
  num? _childPrice;
  bool? _isThisChildSite;
  num? _parentSiteId;

  int? get tmoSiteId => _tmoSiteId;

  String? get statusType => _statusType;

  String? get organizationName => _organizationName;

  String? get mainImage => _mainImage;

  num? get imageCount => _imageCount;

  set statusType(String? value) {
    _statusType = value;
  }

  String? get photoAlbumName => _photoAlbumName;
  String? get siteAddress => _siteAddress;

  int? get albumLocation => _albumLocation;

  String? get longitude => _longitude;

  String? get latitude => _latitude;

  num? get organizationViewer => _organizationViewer;

  num? get organizationSubcollectionId => _organizationSubcollectionId;

  num? get individualUserPrice => _individualUserPrice;

  num? get smallGroupPrice => _smallGroupPrice;

  num? get largeGroupPrice => _largeGroupPrice;

  num? get createdBy => _createdBy;

  num? get organizationDetailId => _organizationDetailId;

  bool? get multilingual => _multilingual;

  String? get thankyouMessage => _thankyouMessage;

  dynamic get albumDescription => _albumDescription;

  String? get downloadableMessage => _downloadableMessage;

  bool? get status => _status;
  bool? get isChildSite => _isChildSite;
  String? get contentType => _contentType;
  String? get imageLink => _imageLink;

  String? get audioLink => _audioLink;

  num? get isTitleImage => _isTitleImage;

  String? get createdAt => _createdAt;

  String? get updatedAt => _updatedAt;

  bool? get isFree => _isFree;
  bool? get isDraft=>_isDraft;

  String? get indoorLatitude => _indoorLatitude;

  String? get indoorLongitude => _indoorLongitude;

  String? get outdoorLatitude => _outdoorLatitude;

  String? get outdoorLongitude => _outdoorLongitude;
  String? get distance=>_distance;
  num? get adultPrice=>_adultPrice;
  num? get childPrice=>_childPrice;
  bool? get isThisChildSite=>_isThisChildSite;
  num? get parentSiteId=>_parentSiteId;


  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['tmo_site_id'] = _tmoSiteId;
    map['statusType'] = _statusType;
    map['organization_name'] = _organizationName;
    map['mainImage'] = _mainImage;
    map['imageCount'] = _imageCount;
    map['photo_album_name'] = _photoAlbumName;
    map['site_address'] = _siteAddress;
    map['album_location'] = _albumLocation;
    map['album_longitude'] = _longitude;
    map['album_latitude'] = _latitude;
    map['indoor_latitude'] = _indoorLatitude;
    map['indoor_longitude'] = _indoorLongitude;
    map['outdoor_latitude'] = _outdoorLatitude;
    map['outdoor_longitude'] = _outdoorLongitude;
    map['organization_viewer'] = _organizationViewer;
    map['organization_subcollection_id'] = _organizationSubcollectionId;
    map['individual_user_price'] = _individualUserPrice;
    map['small_group_price'] = _smallGroupPrice;
    map['large_group_price'] = _largeGroupPrice;
    map['created_by'] = _createdBy;
    map['organization_detail_id'] = _organizationDetailId;
    map['multilingual'] = _multilingual;
    map['thankyou_message'] = _thankyouMessage;
    map['album_description'] = _albumDescription;
    map['downloadable_message'] = _downloadableMessage;
    map['status'] = _status;
    map['isChildSite'] = _isChildSite;
    map['content_type'] = _contentType?.toUpperCase();
    map['is_draft'] = _isDraft;
    map['image_link'] = _imageLink;
    map['audio_link'] = _audioLink;
    map['is_title_image'] = _isTitleImage;
    map['created_at'] = _createdAt;
    map['updated_at'] = _updatedAt;
    map['is_free'] = _isFree;
    // map['distance'] = _distance;
    map['adult_price'] = _adultPrice;
    map['child_price'] = _childPrice;
    map['is_child_site'] = _isThisChildSite;
    map['parent_site_id'] = _parentSiteId;
    return map;
  }
}
