import 'dart:convert';

StartLocation startLocationFromJson(String str) => StartLocation.fromJson(json.decode(str));
String startLocationToJson(StartLocation data) => json.encode(data.toJson());
class StartLocation {
  StartLocation({
      num? lat, 
      num? lng,}){
    _lat = lat;
    _lng = lng;
}

  StartLocation.fromJson(dynamic json) {
    _lat = json['lat'];
    _lng = json['lng'];
  }
  num? _lat;
  num? _lng;

  num? get lat => _lat;
  num? get lng => _lng;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['lat'] = _lat;
    map['lng'] = _lng;
    return map;
  }

}