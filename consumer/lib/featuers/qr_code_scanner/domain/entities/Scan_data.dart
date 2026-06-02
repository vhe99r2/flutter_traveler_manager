/// photoID : 1647
/// siteID : 364
/// link : "http://202.164.56.84:4343/v5/user/qr?siteID=364&photoID=1647"

class ScanData {
  ScanData({
      num? photoID,
      num? siteID,
      String? link,}){
    _photoID = photoID;
    _siteID = siteID;
    _link = link;
}

  ScanData.fromJson(dynamic json) {
    _photoID = json['photoID'];
    _siteID = json['siteID'];
    _link = json['link'];
  }
  num? _photoID;
  num? _siteID;
  String? _link;
ScanData copyWith({  num? photoID,
  num? siteID,
  String? link,
}) => ScanData(  photoID: photoID ?? _photoID,
  siteID: siteID ?? _siteID,
  link: link ?? _link,
);
  num? get photoID => _photoID;
  num? get siteID => _siteID;
  String? get link => _link;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['photoID'] = _photoID;
    map['siteID'] = _siteID;
    map['link'] = _link;
    return map;
  }

}