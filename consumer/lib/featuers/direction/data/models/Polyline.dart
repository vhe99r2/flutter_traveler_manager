import 'dart:convert';

Polyline polylineFromJson(String str) => Polyline.fromJson(json.decode(str));
String polylineToJson(Polyline data) => json.encode(data.toJson());
class Polyline {
  Polyline({
      String? points,}){
    _points = points;
}

  Polyline.fromJson(dynamic json) {
    _points = json['points'];
  }
  String? _points;

  String? get points => _points;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['points'] = _points;
    return map;
  }

}