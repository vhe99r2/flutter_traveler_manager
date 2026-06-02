/// id : 396
/// photo_album_name : "ravi test mohali"

class OrganizationTmoSite {
  OrganizationTmoSite({
      num? id, 
      String? photoAlbumName,}){
    _id = id;
    _photoAlbumName = photoAlbumName;
}

  OrganizationTmoSite.fromJson(dynamic json) {
    _id = json['id'];
    _photoAlbumName = json['photo_album_name'];
  }
  num? _id;
  String? _photoAlbumName;
OrganizationTmoSite copyWith({  num? id,
  String? photoAlbumName,
}) => OrganizationTmoSite(  id: id ?? _id,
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