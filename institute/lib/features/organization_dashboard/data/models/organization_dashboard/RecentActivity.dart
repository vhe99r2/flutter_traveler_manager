import 'dart:convert';

RecentActivity recentActivityFromJson(String str) => RecentActivity.fromJson(json.decode(str));
String recentActivityToJson(RecentActivity data) => json.encode(data.toJson());
class RecentActivity {
  RecentActivity({
      String? name, 
      String? createdAt,
      String? imageLink,
      String? itemStatus,
      String? itemStatusType,
     bool? isVideo,
    String? thumbnail,
  }){
    _name = name;
    _createdAt = createdAt;
    _itemStatus = itemStatus;
    _imageLink=imageLink;
    _itemStatusType=itemStatusType;
    _thumbnail = thumbnail;
    _isVideo=isVideo??false;
}

  RecentActivity.fromJson(dynamic json) {
    _name = json['name'];
    _createdAt = json['created_at'];
    _itemStatus = json['itemStatus'];
    _imageLink=json['image_link'];
    _itemStatusType=json['itemStatusType'];
    _thumbnail = json['video_thumbnail'];
    _isVideo=json['is_video']??false;
  }
  String? _name;
  String? _createdAt;
  String? _imageLink;
  String? _itemStatus;
  String? _itemStatusType;
  String? _thumbnail;
  bool? _isVideo;


  String? get name => _name;
  String? get createdAt => _createdAt;
  String? get imageLink=>_imageLink;
  String? get itemStatus => _itemStatus;
  String? get itemStatusType => _itemStatusType;
  String? get thumbnail => _thumbnail;
  bool? get isVideo => _isVideo;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['name'] = _name;
    map['created_at'] = _createdAt;
    map['itemStatus'] = _itemStatus;
    map['image_link']=_imageLink;
    map['itemStatusType']= _itemStatusType;
    map['video_thumbnail'] = _thumbnail;
    map['is_video'] = _isVideo;
    return map;
  }

}