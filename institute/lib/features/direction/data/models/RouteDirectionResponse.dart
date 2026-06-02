
import 'Routes.dart';
import 'dart:convert';

RouteDirectionResponse routeDirectionResponseFromJson(String str) => RouteDirectionResponse.fromJson(json.decode(str));
String routeDirectionResponseToJson(RouteDirectionResponse data) => json.encode(data.toJson());
class RouteDirectionResponse {
  RouteDirectionResponse({
      List<Routes>? routes, 
      String? status,}){
    _routes = routes;
    _status = status;
}

  RouteDirectionResponse.fromJson(dynamic json) {
    if (json['routes'] != null) {
      _routes = [];
      json['routes'].forEach((v) {
        _routes?.add(Routes.fromJson(v));
      });
    }
    _status = json['status'];
  }

  List<Routes>? _routes;
  String? _status;


  List<Routes>? get routes => _routes;
  String? get status => _status;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    if (_routes != null) {
      map['routes'] = _routes?.map((v) => v.toJson()).toList();
    }
    map['status'] = _status;
    return map;
  }

}

