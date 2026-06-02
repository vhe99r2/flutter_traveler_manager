/// id : 41
/// photoAlbumName : "bhabat outdoor test"
/// image_link : "collection/images/5/1757047001595-1000022750.png"
/// location : "hfhf"
/// album_location : 0

class TmoSites {
  TmoSites({
      num? id, 
      String? photoAlbumName, 
      String? imageLink, 
      String? location, 
      num? albumLocation,}){
    _id = id;
    _photoAlbumName = photoAlbumName;
    _imageLink = imageLink;
    _location = location;
    _albumLocation = albumLocation;
}

  TmoSites.fromJson(dynamic json) {
    _id = json['id'];
    _photoAlbumName = json['photoAlbumName'];
    _imageLink = json['image_link'];
    _location = json['location'];
    _albumLocation = json['album_location'];
  }
  num? _id;
  String? _photoAlbumName;
  String? _imageLink;
  String? _location;
  num? _albumLocation;
TmoSites copyWith({  num? id,
  String? photoAlbumName,
  String? imageLink,
  String? location,
  num? albumLocation,
}) => TmoSites(  id: id ?? _id,
  photoAlbumName: photoAlbumName ?? _photoAlbumName,
  imageLink: imageLink ?? _imageLink,
  location: location ?? _location,
  albumLocation: albumLocation ?? _albumLocation,
);
  num? get id => _id;
  String? get photoAlbumName => _photoAlbumName;
  String? get imageLink => _imageLink;
  String? get location => _location;
  num? get albumLocation => _albumLocation;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = _id;
    map['photoAlbumName'] = _photoAlbumName;
    map['image_link'] = _imageLink;
    map['location'] = _location;
    map['album_location'] = _albumLocation;
    return map;
  }

}