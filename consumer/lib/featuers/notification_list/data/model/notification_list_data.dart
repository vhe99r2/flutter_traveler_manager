import 'shared_by.dart';

/// created_at : "2026-02-20T07:38:34.591Z"
/// description : ""
/// siteId : 396
/// siteName : "ravi test mohali"
/// siteImage : "/collection/images/424/1745211075399-temp_compressed_17452109738104474.jpg"
/// sharedBy : {"name":"tlgt","image":"/1745844414290_06fa41f88e3bf27ec0e6dfc5e2117e0852ec9ccd74c3c140cc64ec4fbefe85d8.jpg"}

class NotificationListData {
  NotificationListData({
    String? createdAt,
    String? description,
    num? siteId,
    String? siteName,
    String? siteImage,
    SharedBy? sharedBy,}){
    _createdAt = createdAt;
    _description = description;
    _siteId = siteId;
    _siteName = siteName;
    _siteImage = siteImage;
    _sharedBy = sharedBy;
  }

  NotificationListData.fromJson(dynamic json) {
    _createdAt = json['created_at'];
    _description = json['description'];
    _siteId = json['siteId'];
    _siteName = json['siteName'];
    _siteImage = json['siteImage'];
    _sharedBy = json['sharedBy'] != null ? SharedBy.fromJson(json['sharedBy']) : null;
  }
  String? _createdAt;
  String? _description;
  num? _siteId;
  String? _siteName;
  String? _siteImage;
  SharedBy? _sharedBy;
  NotificationListData copyWith({  String? createdAt,
    String? description,
    num? siteId,
    String? siteName,
    String? siteImage,
    SharedBy? sharedBy,
  }) => NotificationListData(  createdAt: createdAt ?? _createdAt,
    description: description ?? _description,
    siteId: siteId ?? _siteId,
    siteName: siteName ?? _siteName,
    siteImage: siteImage ?? _siteImage,
    sharedBy: sharedBy ?? _sharedBy,
  );
  String? get createdAt => _createdAt;
  String? get description => _description;
  num? get siteId => _siteId;
  String? get siteName => _siteName;
  String? get siteImage => _siteImage;
  SharedBy? get sharedBy => _sharedBy;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['created_at'] = _createdAt;
    map['description'] = _description;
    map['siteId'] = _siteId;
    map['siteName'] = _siteName;
    map['siteImage'] = _siteImage;
    if (_sharedBy != null) {
      map['sharedBy'] = _sharedBy?.toJson();
    }
    return map;
  }

}