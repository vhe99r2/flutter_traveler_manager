import 'dart:convert';

SavePhotoLocation locationFromJson(String str) => SavePhotoLocation.fromJson(json.decode(str));
String locationToJson(SavePhotoLocation data) => json.encode(data.toJson());
class SavePhotoLocation {
  SavePhotoLocation({
      String? latitude, 
      String? longitude,}){
    _latitude = latitude;
    _longitude = longitude;
}

  SavePhotoLocation.fromJson(dynamic json) {
    _latitude = json['latitude'];
    _longitude = json['longitude'];
  }
  String? _latitude;
  String? _longitude;

  String? get latitude => _latitude;
  String? get longitude => _longitude;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['latitude'] = _latitude;
    map['longitude'] = _longitude;
    return map;
  }

}