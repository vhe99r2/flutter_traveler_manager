import 'dart:convert';

OrganizationCollectionImages organizationCollectionImagesFromJson(String str) =>
    OrganizationCollectionImages.fromJson(json.decode(str));
String organizationCollectionImagesToJson(OrganizationCollectionImages data) =>
    json.encode(data.toJson());

class OrganizationCollectionImages {
  OrganizationCollectionImages({
    num? id,
    String? imageLink,
    bool? status,
    String? createdAt,
    String? updatedAt,
    String? videoThumbnail,
  }) {
    _id = id;
    _imageLink = imageLink;
    _status = status;
    _createdAt = createdAt;
    _updatedAt = updatedAt;
    _videoThumbnail = videoThumbnail;
  }

  OrganizationCollectionImages.fromJson(dynamic json) {
    _id = json['id'];
    _imageLink = json['image_link'];
    _status = json['status'];
    _createdAt = json['created_at'];
    _updatedAt = json['updated_at'];
    _videoThumbnail = json['video_thumbnail'];
  }
  num? _id;
  String? _imageLink;
  bool? _status;
  String? _createdAt;
  String? _updatedAt;
  String? _videoThumbnail;

  num? get id => _id;
  String? get imageLink => _imageLink;
  set setImageLink(String? value) {
    _imageLink = value;
  }
  String? get videoThumbnail => _videoThumbnail;
  set setVideoThumbnail(String? value) {
    _videoThumbnail = value;
  }

  bool? get status => _status;
  String? get createdAt => _createdAt;
  String? get updatedAt => _updatedAt;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = _id;
    map['image_link'] = _imageLink;
    map['status'] = _status;
    map['created_at'] = _createdAt;
    map['updated_at'] = _updatedAt;
    map['video_thumbnail'] = _videoThumbnail;
    return map;
  }
}
