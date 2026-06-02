import 'OrganizationTmoSitePhoto.dart';
import 'dart:convert';

SiteDetailData dataFromJson(String str) => SiteDetailData.fromJson(json.decode(str));
String dataToJson(SiteDetailData data) => json.encode(data.toJson());

class SiteDetailData {
  SiteDetailData({
    num? id,
    String? photoAlbumName,
    int? albumLocation,
    num? organizationViewer,
    num? organizationSubcollectionId,
    num? individualUserPrice,
    num? smallGroupPrice,
    num? largeGroupPrice,
    num? createdBy,
    num? organizationDetailId,
    bool? status,
    bool? isFavourite,
    bool? isFollowed,
    bool? isPhotoSaved,
    bool? multilingual,
    bool? isSiteRated,
    String? createdAt,
    String? updatedAt,
    String? thankyouMessage,
    String? albumDescription,
    String? downloadableMessage,
    List<OrganizationTmoSitePhoto>? organizationTmoSitePhoto,
    String? companyName,
  }) {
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
    _status = status;
    _isFavourite = isFavourite;
    _isFollowed = isFollowed;
    _isPhotoSaved = isPhotoSaved;
    _isSiteRated = isSiteRated;
    _createdAt = createdAt;
    _updatedAt = updatedAt;
    _organizationTmoSitePhoto = organizationTmoSitePhoto;
    _thankyouMessage = thankyouMessage;
    _albumDescription = albumDescription;
    _downloadableMessage = downloadableMessage;
    _multilingual = multilingual;
    _companyName = companyName;
  }

  SiteDetailData.fromJson(dynamic json) {
    _id = json['id'];
    _createdByOrg = json['created_by_org'];
    _photoAlbumName = json['photo_album_name'];
    _albumLocation = json['album_location'];
    _organizationViewer = json['organization_viewer'];
    _organizationSubcollectionId = json['organization_subcollection_id'];
    _individualUserPrice = json['individual_user_price'];
    _smallGroupPrice = json['small_group_price'];
    _largeGroupPrice = json['large_group_price'];
    _createdBy = json['created_by'];
    _organizationDetailId = json['organization_detail_id'];
    _status = json['status'];
    _isFavourite = json['is_favourite'];
    _isFollowed = json['is_followed'];
    _isPhotoSaved = json['is_photo_saved'];
    _isSiteRated = json['is_site_rated'];
    _createdAt = json['created_at'];
    _updatedAt = json['updated_at'];
    _multilingual = json['multilingual'];
    _thankyouMessage = json['thankyou_message'];
    _albumDescription = json['album_description'];
    _downloadableMessage = json['downloadable_message'];
    _companyName = json['organizationDetail']?['company_name'];

    if (json['OrganizationTmoSitePhoto'] != null) {
      _organizationTmoSitePhoto = [];
      json['OrganizationTmoSitePhoto'].forEach((v) {
        _organizationTmoSitePhoto?.add(OrganizationTmoSitePhoto.fromJson(v));
      });
    }
  }

  num? _id;
  String? _photoAlbumName;
  String? _createdByOrg;
  int? _albumLocation;
  num? _organizationViewer;
  num? _organizationSubcollectionId;
  num? _individualUserPrice;
  num? _smallGroupPrice;
  num? _largeGroupPrice;
  num? _createdBy;
  num? _organizationDetailId;
  bool? _status;
  bool? _isFavourite;
  bool? _isFollowed;
  bool? _isPhotoSaved;
  bool? _isSiteRated;
  String? _createdAt;
  String? _updatedAt;
  bool? _multilingual;
  String? _thankyouMessage;
  String? _albumDescription;
  String? _downloadableMessage;
  List<OrganizationTmoSitePhoto>? _organizationTmoSitePhoto;
  String? _companyName;

  num? get id => _id;
  String? get photoAlbumName => _photoAlbumName;
  String? get createdByOrg => _createdByOrg;
  int? get albumLocation => _albumLocation;
  num? get organizationViewer => _organizationViewer;
  num? get organizationSubcollectionId => _organizationSubcollectionId;
  num? get individualUserPrice => _individualUserPrice;
  num? get smallGroupPrice => _smallGroupPrice;
  num? get largeGroupPrice => _largeGroupPrice;
  num? get createdBy => _createdBy;
  num? get organizationDetailId => _organizationDetailId;
  bool? get status => _status;
  bool? get isFavourite => _isFavourite;
  bool? get isFollowed => _isFollowed;
  bool? get isPhotoSaved => _isPhotoSaved;
  bool? get isSiteRated => _isSiteRated;
  String? get createdAt => _createdAt;
  String? get updatedAt => _updatedAt;
  bool? get multilingual => _multilingual;
  String? get thankyouMessage => _thankyouMessage;
  String? get albumDescription => _albumDescription;
  String? get downloadableMessage => _downloadableMessage;
  List<OrganizationTmoSitePhoto>? get organizationTmoSitePhoto => _organizationTmoSitePhoto;
  String? get companyName => _companyName;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = _id;
    map['photo_album_name'] = _photoAlbumName;
    map['created_by_org'] = _createdByOrg;
    map['album_location'] = _albumLocation;
    map['organization_viewer'] = _organizationViewer;
    map['organization_subcollection_id'] = _organizationSubcollectionId;
    map['individual_user_price'] = _individualUserPrice;
    map['small_group_price'] = _smallGroupPrice;
    map['large_group_price'] = _largeGroupPrice;
    map['created_by'] = _createdBy;
    map['organization_detail_id'] = _organizationDetailId;
    map['status'] = _status;
    map['is_favourite'] = _isFavourite;
    map['is_followed'] = _isFollowed;
    map['is_photo_saved'] = _isPhotoSaved;
    map['is_site_rated'] = _isSiteRated;
    map['created_at'] = _createdAt;
    map['updated_at'] = _updatedAt;
    map['organization_detail_id'] = _organizationDetailId;
    map['multilingual'] = _multilingual;
    map['thankyou_message'] = _thankyouMessage;
    map['album_description'] = _albumDescription;
    map['downloadable_message'] = _downloadableMessage;
    map['company_name'] = _companyName;

    if (_organizationTmoSitePhoto != null) {
      map['OrganizationTmoSitePhoto'] = _organizationTmoSitePhoto?.map((v) => v.toJson()).toList();
    }

    return map;
  }

  set isFollowed(bool? value) {
    _isFollowed = value;
  }
  set isSiteRated(bool? value) {
    _isSiteRated = value;
  }


}
