/// id : 364
/// photo_album_name : "Test 3D video"
/// album_location : true
/// organization_viewer : 3
/// organization_subcollection_id : 1
/// individual_user_price : null
/// small_group_price : null
/// large_group_price : null
/// created_by : 154
/// organization_detail_id : 95
/// multilingual : true
/// thankyou_message : "Thanks"
/// album_description : "Thest"
/// downloadable_message : "Thanks"
/// is_draft : false
/// status : true
/// status_type : 1
/// created_at : "2025-03-04T10:16:27.000Z"
/// updated_at : "2025-03-20T10:17:29.956Z"
/// is_free : false
/// content_type : "STANDARD"
/// distance_type : "STANDARD"

class OrganizationTmoSite {
  OrganizationTmoSite({
      num? id, 
      String? photoAlbumName, 
      bool? albumLocation, 
      num? organizationViewer, 
      num? organizationSubcollectionId, 
      dynamic individualUserPrice, 
      dynamic smallGroupPrice, 
      dynamic largeGroupPrice, 
      num? createdBy, 
      num? organizationDetailId, 
      bool? multilingual, 
      String? thankyouMessage, 
      String? albumDescription, 
      String? downloadableMessage, 
      bool? isDraft, 
      bool? status, 
      num? statusType, 
      String? createdAt, 
      String? updatedAt, 
      bool? isFree, 
      String? contentType, 
      String? distanceType,
      bool? isSaveEnabled,
      bool? isFollowed,
      bool? isSiteRated}){
    _id = id;
    _photoAlbumName = photoAlbumName;
    _albumLocation = albumLocation;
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
    _isDraft = isDraft;
    _status = status;
    _statusType = statusType;
    _createdAt = createdAt;
    _updatedAt = updatedAt;
    _isFree = isFree;
    _contentType = contentType;
    _distanceType = distanceType;
    _isSaveEnabled = isSaveEnabled;
    _isFollowed = isFollowed;
    _isSiteRated = isSiteRated;
}

  OrganizationTmoSite.fromJson(dynamic json) {
    _id = json['id'];
    _photoAlbumName = json['photo_album_name'];
    _albumLocation = json['album_location'];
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
    _isDraft = json['is_draft'];
    _status = json['status'];
    _statusType = json['status_type'];
    _createdAt = json['created_at'];
    _updatedAt = json['updated_at'];
    _isFree = json['is_free'];
    _contentType = json['content_type'];
    _distanceType = json['distance_type'];
    _isSaveEnabled = json['is_photo_saved'];
    _isFollowed = json['is_followed'];
    _isSiteRated = json['is_site_rated'];
  }
  num? _id;
  String? _photoAlbumName;
  bool? _albumLocation;
  num? _organizationViewer;
  num? _organizationSubcollectionId;
  dynamic _individualUserPrice;
  dynamic _smallGroupPrice;
  dynamic _largeGroupPrice;
  num? _createdBy;
  num? _organizationDetailId;
  bool? _multilingual;
  String? _thankyouMessage;
  String? _albumDescription;
  String? _downloadableMessage;
  bool? _isDraft;
  bool? _status;
  num? _statusType;
  String? _createdAt;
  String? _updatedAt;
  bool? _isFree;
  String? _contentType;
  String? _distanceType;
  bool? _isSaveEnabled;
  bool? _isFollowed;
  bool? _isSiteRated;
OrganizationTmoSite copyWith({  num? id,
  String? photoAlbumName,
  bool? albumLocation,
  num? organizationViewer,
  num? organizationSubcollectionId,
  dynamic individualUserPrice,
  dynamic smallGroupPrice,
  dynamic largeGroupPrice,
  num? createdBy,
  num? organizationDetailId,
  bool? multilingual,
  String? thankyouMessage,
  String? albumDescription,
  String? downloadableMessage,
  bool? isDraft,
  bool? status,
  num? statusType,
  String? createdAt,
  String? updatedAt,
  bool? isFree,
  String? contentType,
  String? distanceType,
  bool? isSaveEnabled,
  bool? isFollowed,
  bool? isSiteRated,
}) => OrganizationTmoSite(  id: id ?? _id,
  photoAlbumName: photoAlbumName ?? _photoAlbumName,
  albumLocation: albumLocation ?? _albumLocation,
  organizationViewer: organizationViewer ?? _organizationViewer,
  organizationSubcollectionId: organizationSubcollectionId ?? _organizationSubcollectionId,
  individualUserPrice: individualUserPrice ?? _individualUserPrice,
  smallGroupPrice: smallGroupPrice ?? _smallGroupPrice,
  largeGroupPrice: largeGroupPrice ?? _largeGroupPrice,
  createdBy: createdBy ?? _createdBy,
  organizationDetailId: organizationDetailId ?? _organizationDetailId,
  multilingual: multilingual ?? _multilingual,
  thankyouMessage: thankyouMessage ?? _thankyouMessage,
  albumDescription: albumDescription ?? _albumDescription,
  downloadableMessage: downloadableMessage ?? _downloadableMessage,
  isDraft: isDraft ?? _isDraft,
  status: status ?? _status,
  statusType: statusType ?? _statusType,
  createdAt: createdAt ?? _createdAt,
  updatedAt: updatedAt ?? _updatedAt,
  isFree: isFree ?? _isFree,
  contentType: contentType ?? _contentType,
  distanceType: distanceType ?? _distanceType,
  isSaveEnabled: isSaveEnabled ?? _isSaveEnabled,
  isFollowed: isFollowed ?? _isFollowed,
  isSiteRated: isSiteRated ?? _isSiteRated,
);
  num? get id => _id;
  String? get photoAlbumName => _photoAlbumName;
  bool? get albumLocation => _albumLocation;
  num? get organizationViewer => _organizationViewer;
  num? get organizationSubcollectionId => _organizationSubcollectionId;
  dynamic get individualUserPrice => _individualUserPrice;
  dynamic get smallGroupPrice => _smallGroupPrice;
  dynamic get largeGroupPrice => _largeGroupPrice;
  num? get createdBy => _createdBy;
  num? get organizationDetailId => _organizationDetailId;
  bool? get multilingual => _multilingual;
  String? get thankyouMessage => _thankyouMessage;
  String? get albumDescription => _albumDescription;
  String? get downloadableMessage => _downloadableMessage;
  bool? get isDraft => _isDraft;
  bool? get status => _status;
  num? get statusType => _statusType;
  String? get createdAt => _createdAt;
  String? get updatedAt => _updatedAt;
  bool? get isFree => _isFree;
  String? get contentType => _contentType;
  String? get distanceType => _distanceType;
  bool? get isSaveEnabled => _isSaveEnabled;
  bool? get isFollowed => _isFollowed;
  bool? get isSiteRated => _isSiteRated;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = _id;
    map['photo_album_name'] = _photoAlbumName;
    map['album_location'] = _albumLocation;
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
    map['is_draft'] = _isDraft;
    map['status'] = _status;
    map['status_type'] = _statusType;
    map['created_at'] = _createdAt;
    map['updated_at'] = _updatedAt;
    map['is_free'] = _isFree;
    map['content_type'] = _contentType;
    map['distance_type'] = _distanceType;
    map['is_photo_saved'] = _isSaveEnabled;
    map['is_followed'] = _isFollowed;
    map['is_site_rated'] = _isSiteRated;
    return map;
  }
  set isFollowed(bool? value) {
    _isFollowed = value;
  }
  set isSiteRated(bool? value) {
    _isSiteRated = value;
  }
}