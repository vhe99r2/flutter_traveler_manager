class NearByLocationResponse {
  NearByLocationResponse({
      List<NearByLocationData>? data,
      String? message, 
      String? status, 
      dynamic error, 
      num? statusCode,}){
    _data = data;
    _message = message;
    _status = status;
    _error = error;
    _statusCode = statusCode;
}

  NearByLocationResponse.fromJson(dynamic json) {
    if (json['data'] != null) {
      _data = [];
      json['data'].forEach((v) {
        _data?.add(NearByLocationData.fromJson(v));
      });
    }
    _message = json['message'];
    _status = json['status'];
    _error = json['error'];
    _statusCode = json['statusCode'];
  }
  List<NearByLocationData>? _data;
  String? _message;
  String? _status;
  dynamic _error;
  num? _statusCode;
NearByLocationResponse copyWith({  List<NearByLocationData>? data,
  String? message,
  String? status,
  dynamic error,
  num? statusCode,
}) => NearByLocationResponse(  data: data ?? _data,
  message: message ?? _message,
  status: status ?? _status,
  error: error ?? _error,
  statusCode: statusCode ?? _statusCode,
);
  List<NearByLocationData>? get data => _data;
  String? get message => _message;
  String? get status => _status;
  dynamic get error => _error;
  num? get statusCode => _statusCode;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    if (_data != null) {
      map['data'] = _data?.map((v) => v.toJson()).toList();
    }
    map['message'] = _message;
    map['status'] = _status;
    map['error'] = _error;
    map['statusCode'] = _statusCode;
    return map;
  }

}

class NearByLocationData {
  NearByLocationData({
     int? tmoSiteId,
     String? photoAlbumName,
      num? albumLocation, 
      num? organizationViewer, 
      num? organizationSubcollectionId, 
      num? individualUserPrice, 
      num? createdBy, 
      String? createdByUser, 
      num? organizationDetailId, 
      double? longitude,
      double? latitude,
      dynamic imageLink, 
      dynamic isTitleImage, 
      dynamic imageLatitude, 
      dynamic imageLongitude,}){
    _photoAlbumName = photoAlbumName;
    _albumLocation = albumLocation;
    _organizationViewer = organizationViewer;
    _organizationSubcollectionId = organizationSubcollectionId;
    _individualUserPrice = individualUserPrice;
    _createdBy = createdBy;
    _createdByUser = createdByUser;
    _organizationDetailId = organizationDetailId;
    _longitude = longitude;
    _latitude = latitude;
    _imageLink = imageLink;
    _isTitleImage = isTitleImage;
    _imageLatitude = imageLatitude;
    _imageLongitude = imageLongitude;
}

  NearByLocationData.fromJson(dynamic json) {
    _tmoSiteId=json['tmo_site_id'];
    _photoAlbumName = json['photo_album_name'];
    _albumLocation = json['album_location'];
    _organizationViewer = json['organization_viewer'];
    _organizationSubcollectionId = json['organization_subcollection_id'];
    _individualUserPrice = json['individual_user_price'];
    _createdBy = json['created_by'];
    _createdByUser = json['created_by_user'];
    _organizationDetailId = json['organization_detail_id'];
    _longitude = json['longitude'];
    _latitude = json['latitude'];
    _imageLink = json['image_link'];
    _isTitleImage = json['is_title_image'];
    _imageLatitude = json['image_latitude'];
    _imageLongitude = json['image_longitude'];
  }
  int? _tmoSiteId;
  String? _photoAlbumName;
  num? _albumLocation;
  num? _organizationViewer;
  num? _organizationSubcollectionId;
  num? _individualUserPrice;
  num? _createdBy;
  String? _createdByUser;
  num? _organizationDetailId;
  double? _longitude;
  double? _latitude;
  dynamic _imageLink;
  dynamic _isTitleImage;
  dynamic _imageLatitude;
  dynamic _imageLongitude;
  NearByLocationData copyWith({  int? tmoSiteId,String? photoAlbumName,
  num? albumLocation,
  num? organizationViewer,
  num? organizationSubcollectionId,
  num? individualUserPrice,
  num? createdBy,
  String? createdByUser,
  num? organizationDetailId,
    double? longitude,
    double? latitude,
  dynamic imageLink,
  dynamic isTitleImage,
  dynamic imageLatitude,
  dynamic imageLongitude,
}) => NearByLocationData(  tmoSiteId: tmoSiteId?? _tmoSiteId,photoAlbumName: photoAlbumName ?? _photoAlbumName,
  albumLocation: albumLocation ?? _albumLocation,
  organizationViewer: organizationViewer ?? _organizationViewer,
  organizationSubcollectionId: organizationSubcollectionId ?? _organizationSubcollectionId,
  individualUserPrice: individualUserPrice ?? _individualUserPrice,
  createdBy: createdBy ?? _createdBy,
  createdByUser: createdByUser ?? _createdByUser,
  organizationDetailId: organizationDetailId ?? _organizationDetailId,
  longitude: longitude ?? _longitude,
  latitude: latitude ?? _latitude,
  imageLink: imageLink ?? _imageLink,
  isTitleImage: isTitleImage ?? _isTitleImage,
  imageLatitude: imageLatitude ?? _imageLatitude,
  imageLongitude: imageLongitude ?? _imageLongitude,
);
  int? get tmoSiteId => _tmoSiteId;
  String? get photoAlbumName => _photoAlbumName;
  num? get albumLocation => _albumLocation;
  num? get organizationViewer => _organizationViewer;
  num? get organizationSubcollectionId => _organizationSubcollectionId;
  num? get individualUserPrice => _individualUserPrice;
  num? get createdBy => _createdBy;
  String? get createdByUser => _createdByUser;
  num? get organizationDetailId => _organizationDetailId;
  double? get longitude => _longitude;
  double? get latitude => _latitude;
  dynamic get imageLink => _imageLink;
  dynamic get isTitleImage => _isTitleImage;
  dynamic get imageLatitude => _imageLatitude;
  dynamic get imageLongitude => _imageLongitude;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['photo_album_name'] = _photoAlbumName;
    map['tmo_site_id'] = _tmoSiteId;
    map['album_location'] = _albumLocation;
    map['organization_viewer'] = _organizationViewer;
    map['organization_subcollection_id'] = _organizationSubcollectionId;
    map['individual_user_price'] = _individualUserPrice;
    map['created_by'] = _createdBy;
    map['created_by_user'] = _createdByUser;
    map['organization_detail_id'] = _organizationDetailId;
    map['longitude'] = _longitude;
    map['latitude'] = _latitude;
    map['image_link'] = _imageLink;
    map['is_title_image'] = _isTitleImage;
    map['image_latitude'] = _imageLatitude;
    map['image_longitude'] = _imageLongitude;
    return map;
  }

}