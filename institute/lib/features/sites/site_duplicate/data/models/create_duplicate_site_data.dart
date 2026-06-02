/// id : 370
/// photo_album_name : "SitetestRégionlevel"
/// album_location : 2
/// organization_viewer : 1

class CreateDuplicateSiteData {
  CreateDuplicateSiteData({
      num? id, 
      String? photoAlbumName, 
      num? albumLocation, 
      num? organizationViewer,}){
    _id = id;
    _photoAlbumName = photoAlbumName;
    _albumLocation = albumLocation;
    _organizationViewer = organizationViewer;
}

  CreateDuplicateSiteData.fromJson(dynamic json) {
    _id = json['tmo_site_id'];
    _photoAlbumName = json['photo_album_name'];
    _albumLocation = json['album_location'];
    _organizationViewer = json['organization_viewer'];
  }
  num? _id;
  String? _photoAlbumName;
  num? _albumLocation;
  num? _organizationViewer;
  CreateDuplicateSiteData copyWith({  num? id,
  String? photoAlbumName,
  num? albumLocation,
  num? organizationViewer,
}) => CreateDuplicateSiteData(  id: id ?? _id,
  photoAlbumName: photoAlbumName ?? _photoAlbumName,
  albumLocation: albumLocation ?? _albumLocation,
  organizationViewer: organizationViewer ?? _organizationViewer,
);
  num? get id => _id;
  String? get photoAlbumName => _photoAlbumName;
  num? get albumLocation => _albumLocation;
  num? get organizationViewer => _organizationViewer;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['tmo_site_id'] = _id;
    map['photo_album_name'] = _photoAlbumName;
    map['album_location'] = _albumLocation;
    map['organization_viewer'] = _organizationViewer;
    return map;
  }

}