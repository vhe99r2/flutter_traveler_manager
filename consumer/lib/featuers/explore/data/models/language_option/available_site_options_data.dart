/// id : 404
/// photo_album_name : "ravi test mohali"

class AvailableSiteOptionsData {
  AvailableSiteOptionsData({
    int? id,
    String? photoAlbumName,}){
    _id = id;
    _photoAlbumName = photoAlbumName;
  }

  AvailableSiteOptionsData.fromJson(dynamic json) {
    _id = json['id'];
    _photoAlbumName = json['photo_album_name'];
  }
  int? _id;
  String? _photoAlbumName;
  AvailableSiteOptionsData copyWith({  int? id,
    String? photoAlbumName,
  }) => AvailableSiteOptionsData(  id: id ?? _id,
    photoAlbumName: photoAlbumName ?? _photoAlbumName,
  );
  int? get id => _id;
  String? get photoAlbumName => _photoAlbumName;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = _id;
    map['photo_album_name'] = _photoAlbumName;
    return map;
  }

}