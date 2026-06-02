import 'dart:convert';
import 'SavePhotoLocation.dart';

SavePhotoItems itemsFromJson(String str) =>
    SavePhotoItems.fromJson(json.decode(str));

String itemsToJson(SavePhotoItems data) => json.encode(data.toJson());

class SavePhotoItems {
  SavePhotoItems({
    num? photoId,
    String? title,
    String? description,
    String? photoAlbumName,
    String? audioFileLink,
    String? imageUrl,
    num? tmoSiteId,
    SavePhotoLocation? location,
    num? siteYear,
    String? siteLocation,
    String? createdAt,
    String? userSavedCreatedAt,
    bool? isImmersiveContent,
  }) {
    _photoId = photoId;
    _title = title;
    _description = description;
    _photoAlbumName = photoAlbumName;
    _audioFileLink = audioFileLink;
    _imageUrl = imageUrl;
    _tmoSiteId = tmoSiteId;
    _location = location;
    _siteYear = siteYear;
    _siteLocation = siteLocation;
    _createdAt = createdAt;
    _userSavedCreatedAt = userSavedCreatedAt;
    _isImmersiveContent = isImmersiveContent;
  }

  SavePhotoItems.fromJson(dynamic json) {
    _photoId = json['photo_id'];
    _title = json['title'];
    _description = json['description'];
    _photoAlbumName = json['photoAlbumName'];
    _audioFileLink = json['audio_file_link'];
    _imageUrl = json['imageUrl'];
    _tmoSiteId = json['tmo_siteId'];
    _location = json['location'] != null
        ? SavePhotoLocation.fromJson(json['location'])
        : null;
    _siteYear = json['site_year'];
    _siteLocation = json['site_location'];
    _createdAt = json['created_at'];
    _userSavedCreatedAt = json['user_saved_created_at'];
    _isImmersiveContent = json['is_immersive_content'] ?? false;
  }

  num? _photoId;
  String? _title;
  String? _description;
  String? _photoAlbumName;
  String? _audioFileLink;
  String? _imageUrl;
  num? _tmoSiteId;
  SavePhotoLocation? _location;
  num? _siteYear;
  String? _siteLocation;
  String? _createdAt;
  String? _userSavedCreatedAt;
  bool? _isImmersiveContent;

  num? get photoId => _photoId;
  String? get title => _title;
  String? get description => _description;
  String? get photoAlbumName => _photoAlbumName;
  String? get audioFileLink => _audioFileLink;
  String? get imageUrl => _imageUrl;
  num? get tmoSiteId => _tmoSiteId;
  SavePhotoLocation? get location => _location;
  num? get siteYear => _siteYear;
  String? get siteLocation => _siteLocation;
  String? get createdAt => _createdAt;
  String? get userSavedCreatedAt => _userSavedCreatedAt;
  bool? get isImmersiveContent => _isImmersiveContent;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['photo_id'] = _photoId;
    map['title'] = _title;
    map['description'] = _description;
    map['photoAlbumName'] = _photoAlbumName;
    map['audio_file_link'] = _audioFileLink;
    map['imageUrl'] = _imageUrl;
    map['tmo_siteId'] = _tmoSiteId;
    if (_location != null) {
      map['location'] = _location?.toJson();
    }
    map['site_year'] = _siteYear;
    map['site_location'] = _siteLocation;
    map['created_at'] = _createdAt;
    map['user_saved_created_at'] = _userSavedCreatedAt;
    map['is_immersive_content'] = _isImmersiveContent;
    return map;
  }
}
