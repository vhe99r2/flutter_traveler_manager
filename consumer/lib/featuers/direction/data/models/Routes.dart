
import 'Legs.dart';
import 'OverviewPolyline.dart';
import 'dart:convert';

Routes routesFromJson(String str) => Routes.fromJson(json.decode(str));
String routesToJson(Routes data) => json.encode(data.toJson());
class Routes {
  Routes({
      String? copyrights, 
      List<Legs>? legs, 
      OverviewPolyline? overviewPolyline, 
      String? summary, 
      List<dynamic>? warnings, 
      List<dynamic>? waypointOrder,}){
    _copyrights = copyrights;
    _legs = legs;
    _overviewPolyline = overviewPolyline;
    _summary = summary;
    _warnings = warnings;
    _waypointOrder = waypointOrder;
}

  Routes.fromJson(dynamic json) {
    _copyrights = json['copyrights'];
    if (json['legs'] != null) {
      _legs = [];
      json['legs'].forEach((v) {
        _legs?.add(Legs.fromJson(v));
      });
    }
    _overviewPolyline = json['overview_polyline'] != null ? OverviewPolyline.fromJson(json['overview_polyline']) : null;
    _summary = json['summary'];
    if (json['warnings'] != null) {
      _warnings = [];
      json['warnings'].forEach((v) {
      //  _warnings?.add(Dynamic.fromJson(v));
      });
    }
    if (json['waypoint_order'] != null) {
      _waypointOrder = [];
      json['waypoint_order'].forEach((v) {
       // _waypointOrder?.add(Dynamic.fromJson(v));
      });
    }
  }

  String? _copyrights;
  List<Legs>? _legs;
  OverviewPolyline? _overviewPolyline;
  String? _summary;
  List<dynamic>? _warnings;
  List<dynamic>? _waypointOrder;
  String? get copyrights => _copyrights;
  List<Legs>? get legs => _legs;
  OverviewPolyline? get overviewPolyline => _overviewPolyline;
  String? get summary => _summary;
  List<dynamic>? get warnings => _warnings;
  List<dynamic>? get waypointOrder => _waypointOrder;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};

    map['copyrights'] = _copyrights;
    if (_legs != null) {
      map['legs'] = _legs?.map((v) => v.toJson()).toList();
    }
    if (_overviewPolyline != null) {
      map['overview_polyline'] = _overviewPolyline?.toJson();
    }
    map['summary'] = _summary;
    if (_warnings != null) {
      map['warnings'] = _warnings?.map((v) => v.toJson()).toList();
    }
    if (_waypointOrder != null) {
      map['waypoint_order'] = _waypointOrder?.map((v) => v.toJson()).toList();
    }
    return map;
  }

}