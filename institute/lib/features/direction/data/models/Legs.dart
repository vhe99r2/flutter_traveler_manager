import 'Distance.dart';
import 'Duration.dart';
import 'EndLocation.dart';
import 'StartLocation.dart';
import 'Steps.dart';
import 'dart:convert';

Legs legsFromJson(String str) => Legs.fromJson(json.decode(str));

String legsToJson(Legs data) => json.encode(data.toJson());

class Legs {
  Legs({
    Distance? distance,
    Duration? duration,
    String? endAddress,
    EndLocation? endLocation,
    String? startAddress,
    StartLocation? startLocation,
    List<Steps>? steps,
    List<dynamic>? trafficSpeedEntry,
    List<dynamic>? viaWaypoint,
  }) {
    _distance = distance;
    _duration = duration;
    _endAddress = endAddress;
    _endLocation = endLocation;
    _startAddress = startAddress;
    _startLocation = startLocation;
    _steps = steps;
    _trafficSpeedEntry = trafficSpeedEntry;
    _viaWaypoint = viaWaypoint;
  }

  Legs.fromJson(dynamic json) {
    _distance =
        json['distance'] != null ? Distance.fromJson(json['distance']) : null;
    _duration =
        json['duration'] != null ? Duration.fromJson(json['duration']) : null;
    _endAddress = json['end_address'];
    _endLocation = json['end_location'] != null
        ? EndLocation.fromJson(json['end_location'])
        : null;
    _startAddress = json['start_address'];
    _startLocation = json['start_location'] != null
        ? StartLocation.fromJson(json['start_location'])
        : null;
    if (json['steps'] != null) {
      _steps = [];
      json['steps'].forEach((v) {
        _steps?.add(Steps.fromJson(v));
      });
    }
    if (json['traffic_speed_entry'] != null) {
      _trafficSpeedEntry = [];
      json['traffic_speed_entry'].forEach((v) {
        // _trafficSpeedEntry?.add(Dynamic.fromJson(v));
      });
    }
    if (json['via_waypoint'] != null) {
      _viaWaypoint = [];
      json['via_waypoint'].forEach((v) {
        // _viaWaypoint?.add(Dynamic.fromJson(v));
      });
    }
  }

  Distance? _distance;
  Duration? _duration;
  String? _endAddress;
  EndLocation? _endLocation;
  String? _startAddress;
  StartLocation? _startLocation;
  List<Steps>? _steps;
  List<dynamic>? _trafficSpeedEntry;
  List<dynamic>? _viaWaypoint;

  Distance? get distance => _distance;

  Duration? get duration => _duration;

  String? get endAddress => _endAddress;

  EndLocation? get endLocation => _endLocation;

  String? get startAddress => _startAddress;

  StartLocation? get startLocation => _startLocation;

  List<Steps>? get steps => _steps;

  List<dynamic>? get trafficSpeedEntry => _trafficSpeedEntry;

  List<dynamic>? get viaWaypoint => _viaWaypoint;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    if (_distance != null) {
      map['distance'] = _distance?.toJson();
    }
    if (_duration != null) {
      map['duration'] = _duration?.toJson();
    }
    map['end_address'] = _endAddress;
    if (_endLocation != null) {
      map['end_location'] = _endLocation?.toJson();
    }
    map['start_address'] = _startAddress;
    if (_startLocation != null) {
      map['start_location'] = _startLocation?.toJson();
    }
    if (_steps != null) {
      map['steps'] = _steps?.map((v) => v.toJson()).toList();
    }
    if (_trafficSpeedEntry != null) {
      map['traffic_speed_entry'] =
          _trafficSpeedEntry?.map((v) => v.toJson()).toList();
    }
    if (_viaWaypoint != null) {
      map['via_waypoint'] = _viaWaypoint?.map((v) => v.toJson()).toList();
    }
    return map;
  }
}
