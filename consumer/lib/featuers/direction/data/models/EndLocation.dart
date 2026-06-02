import 'dart:convert';

EndLocation endLocationFromJson(String str) => EndLocation.fromJson(json.decode(str));
String endLocationToJson(EndLocation data) => json.encode(data.toJson());
class EndLocation {
  EndLocation({
      num? lat, 
      num? lng,}){
    _lat = lat;
    _lng = lng;
}

  EndLocation.fromJson(dynamic json) {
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