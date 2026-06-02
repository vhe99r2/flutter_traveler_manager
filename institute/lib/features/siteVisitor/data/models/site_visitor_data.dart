import 'UserVisitedTmoSites.dart';
import 'user_count.dart';

class SiteVisitorData {
  SiteVisitorData({
    num? id,
    String? photoAlbumName,
    int? albumLocation,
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
    Count? count,}){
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
    _count = count;
  }

  SiteVisitorData.fromJson(dynamic json) {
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
    _count = json['_count'] != null ? Count.fromJson(json['_count']) : null;
  }
  num? _id;
  String? _photoAlbumName;
  int? _albumLocation;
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
  Count? _count;
  SiteVisitorData copyWith({  num? id,
    String? photoAlbumName,
    int? albumLocation,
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
    Count? count,
  }) => SiteVisitorData(  id: id ?? _id,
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
    count: count ?? _count,
  );
  num? get id => _id;
  String? get photoAlbumName => _photoAlbumName;
  int? get albumLocation => _albumLocation;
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
  Count? get count => _count;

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
    if (_count != null) {
      map['_count'] = _count?.toJson();
    }
    return map;
  }
}