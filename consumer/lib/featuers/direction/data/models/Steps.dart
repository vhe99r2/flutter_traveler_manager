import 'Distance.dart';
import 'Duration.dart';
import 'EndLocation.dart';
import 'Polyline.dart';
import 'StartLocation.dart';
import 'dart:convert';

Steps stepsFromJson(String str) => Steps.fromJson(json.decode(str));
String stepsToJson(Steps data) => json.encode(data.toJson());
class Steps {
  Steps({
      Distance? distance, 
      Duration? duration, 
      EndLocation? endLocation, 
      String? htmlInstructions, 
      Polyline? polyline, 
      StartLocation? startLocation, 
      String? travelMode,}){
    _distance = distance;
    _duration = duration;
    _endLocation = endLocation;
    _htmlInstructions = htmlInstructions;
    _polyline = polyline;
    _startLocation = startLocation;
    _travelMode = travelMode;
}

  Steps.fromJson(dynamic json) {
    _distance = json['distance'] != null ? Distance.fromJson(json['distance']) : null;
    _duration = json['duration'] != null ? Duration.fromJson(json['duration']) : null;
    _endLocation = json['end_location'] != null ? EndLocation.fromJson(json['end_location']) : null;
    _htmlInstructions = json['html_instructions'];
    _polyline = json['polyline'] != null ? Polyline.fromJson(json['polyline']) : null;
    _startLocation = json['start_location'] != null ? StartLocation.fromJson(json['start_location']) : null;
    _travelMode = json['travel_mode'];
  }
  Distance? _distance;
  Duration? _duration;
  EndLocation? _endLocation;
  String? _htmlInstructions;
  Polyline? _polyline;
  StartLocation? _startLocation;
  String? _travelMode;

  Distance? get distance => _distance;
  Duration? get duration => _duration;
  EndLocation? get endLocation => _endLocation;
  String? get htmlInstructions => _htmlInstructions;
  Polyline? get polyline => _polyline;
  StartLocation? get startLocation => _startLocation;
  String? get travelMode => _travelMode;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    if (_distance != null) {
      map['distance'] = _distance?.toJson();
    }
    if (_duration != null) {
      map['duration'] = _duration?.toJson();
    }
    if (_endLocation != null) {
      map['end_location'] = _endLocation?.toJson();
    }
    map['html_instructions'] = _htmlInstructions;
    if (_polyline != null) {
      map['polyline'] = _polyline?.toJson();
    }
    if (_startLocation != null) {
      map['start_location'] = _startLocation?.toJson();
    }
    map['travel_mode'] = _travelMode;
    return map;
  }

}