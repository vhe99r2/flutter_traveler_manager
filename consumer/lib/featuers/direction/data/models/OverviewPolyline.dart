import 'dart:convert';

OverviewPolyline overviewPolylineFromJson(String str) => OverviewPolyline.fromJson(json.decode(str));
String overviewPolylineToJson(OverviewPolyline data) => json.encode(data.toJson());
class OverviewPolyline {
  OverviewPolyline({
      String? points,}){
    _points = points;
}

  OverviewPolyline.fromJson(dynamic json) {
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