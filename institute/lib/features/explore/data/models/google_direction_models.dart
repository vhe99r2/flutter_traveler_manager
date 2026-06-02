import '../../domain/entities/google_direction_entities.dart';

class DirectionsModel extends DirectionsEntity {
  const DirectionsModel({
    required super.geocodedWaypoints,
    required super.routes,
    required super.status,
  });

  factory DirectionsModel.fromJson(Map<String, dynamic> json) {
    return DirectionsModel(
      geocodedWaypoints: (json['geocoded_waypoints'] as List)
          .map((w) => WaypointModel.fromJson(w))
          .toList(),
      routes:
          (json['routes'] as List).map((r) => RouteModel.fromJson(r)).toList(),
      status: json['status'],
    );
  }
}

class WaypointModel extends WaypointEntity {
  const WaypointModel({
    required super.geocoderStatus,
    required super.placeId,
    required super.types,
  });

  factory WaypointModel.fromJson(Map<String, dynamic> json) {
    return WaypointModel(
      geocoderStatus: json['geocoder_status'],
      placeId: json['place_id'],
      types: List<String>.from(json['types']),
    );
  }
}

class RouteModel extends RouteEntity {
  const RouteModel({
    required super.bounds,
    required super.copyrights,
    required super.legs,
    required super.overviewPolyline,
    required super.summary,
    required super.warnings,
    required super.waypointOrder,
  });

  factory RouteModel.fromJson(Map<String, dynamic> json) {
    return RouteModel(
      bounds: BoundsModel.fromJson(json['bounds']),
      copyrights: json['copyrights'],
      legs: (json['legs'] as List).map((l) => LegModel.fromJson(l)).toList(),
      overviewPolyline: PolylineModel.fromJson(json['overview_polyline']),
      summary: json['summary'],
      warnings: List<String>.from(json['warnings']),
      waypointOrder: List<int>.from(json['waypoint_order']),
    );
  }
}

class BoundsModel extends BoundsEntity {
  const BoundsModel({
    required super.northeast,
    required super.southwest,
  });

  factory BoundsModel.fromJson(Map<String, dynamic> json) {
    return BoundsModel(
      northeast: LocationModel.fromJson(json['northeast']),
      southwest: LocationModel.fromJson(json['southwest']),
    );
  }
}

class LocationModel extends LocationEntity {
  const LocationModel({
    required super.lat,
    required super.lng,
  });

  factory LocationModel.fromJson(Map<String, dynamic> json) {
    return LocationModel(
      lat: json['lat'],
      lng: json['lng'],
    );
  }
}

class LegModel extends LegEntity {
  const LegModel({
    required super.distance,
    required super.duration,
    required super.endAddress,
    required super.endLocation,
    required super.startAddress,
    required super.startLocation,
    required super.steps,
  });

  factory LegModel.fromJson(Map<String, dynamic> json) {
    return LegModel(
      distance: TextValueModel.fromJson(json['distance']),
      duration: TextValueModel.fromJson(json['duration']),
      endAddress: json['end_address'],
      endLocation: LocationModel.fromJson(json['end_location']),
      startAddress: json['start_address'],
      startLocation: LocationModel.fromJson(json['start_location']),
      steps: (json['steps'] as List).map((s) => StepModel.fromJson(s)).toList(),
    );
  }
}

class TextValueModel extends TextValueEntity {
  const TextValueModel({
    required super.text,
    required super.value,
  });

  factory TextValueModel.fromJson(Map<String, dynamic> json) {
    return TextValueModel(
      text: json['text'],
      value: json['value'],
    );
  }
}

class StepModel extends StepEntity {
  const StepModel({
    required super.distance,
    required super.duration,
    required super.endLocation,
    required super.htmlInstructions,
    super.maneuver,
    required super.polyline,
    required super.startLocation,
    required super.travelMode,
  });

  factory StepModel.fromJson(Map<String, dynamic> json) {
    return StepModel(
      distance: TextValueModel.fromJson(json['distance']),
      duration: TextValueModel.fromJson(json['duration']),
      endLocation: LocationModel.fromJson(json['end_location']),
      htmlInstructions: json['html_instructions'],
      maneuver: json['maneuver'],
      polyline: PolylineModel.fromJson(json['polyline']),
      startLocation: LocationModel.fromJson(json['start_location']),
      travelMode: json['travel_mode'],
    );
  }
}

class PolylineModel extends PolylineEntity {
  const PolylineModel({
    required super.points,
  });

  factory PolylineModel.fromJson(Map<String, dynamic> json) {
    return PolylineModel(
      points: json['points'],
    );
  }
}
