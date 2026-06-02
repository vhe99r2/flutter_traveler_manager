
class OrganizationTmoSiteData {
  OrganizationTmoSiteData({
      num? id, 
      String? photoAlbumName,}){
    _id = id;
    _photoAlbumName = photoAlbumName;
}

  OrganizationTmoSiteData.fromJson(dynamic json) {
    _id = json['id'];
    _photoAlbumName = json['photo_album_name'];
  }
  num? _id;
  String? _photoAlbumName;
OrganizationTmoSiteData copyWith({  num? id,
  String? photoAlbumName,
}) => OrganizationTmoSiteData(  id: id ?? _id,
  photoAlbumName: photoAlbumName ?? _photoAlbumName,
);
  num? get id => _id;
  String? get photoAlbumName => _photoAlbumName;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = _id;
    map['photo_album_name'] = _photoAlbumName;
    return map;
  }

}