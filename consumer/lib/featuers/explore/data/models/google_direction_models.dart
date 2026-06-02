
import '../../domain/entities/google_direction_entities.dart';


class DirectionsModel extends DirectionsEntity {
  const DirectionsModel({
    required List<WaypointEntity> geocodedWaypoints,
    required List<RouteEntity> routes,
    required String status,
  }) : super(
    geocodedWaypoints: geocodedWaypoints,
    routes: routes,
    status: status,
  );

  factory DirectionsModel.fromJson(Map<String, dynamic> json) {
    return DirectionsModel(
      geocodedWaypoints: (json['geocoded_waypoints'] as List)
          .map((w) => WaypointModel.fromJson(w))
          .toList(),
      routes: (json['routes'] as List)
          .map((r) => RouteModel.fromJson(r))
          .toList(),
      status: json['status'],
    );
  }
}

class WaypointModel extends WaypointEntity {
  const WaypointModel({
    required String geocoderStatus,
    required String placeId,
    required List<String> types,
  }) : super(
    geocoderStatus: geocoderStatus,
    placeId: placeId,
    types: types,
  );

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
    required BoundsEntity bounds,
    required String copyrights,
    required List<LegEntity> legs,
    required PolylineEntity overviewPolyline,
    required String summary,
    required List<String> warnings,
    required List<int> waypointOrder,
  }) : super(
    bounds: bounds,
    copyrights: copyrights,
    legs: legs,
    overviewPolyline: overviewPolyline,
    summary: summary,
    warnings: warnings,
    waypointOrder: waypointOrder,
  );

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
    required LocationEntity northeast,
    required LocationEntity southwest,
  }) : super(
    northeast: northeast,
    southwest: southwest,
  );

  factory BoundsModel.fromJson(Map<String, dynamic> json) {
    return BoundsModel(
      northeast: LocationModel.fromJson(json['northeast']),
      southwest: LocationModel.fromJson(json['southwest']),
    );
  }
}

class LocationModel extends LocationEntity {
  const LocationModel({
    required double lat,
    required double lng,
  }) : super(
    lat: lat,
    lng: lng,
  );

  factory LocationModel.fromJson(Map<String, dynamic> json) {
    return LocationModel(
      lat: json['lat'],
      lng: json['lng'],
    );
  }
}

class LegModel extends LegEntity {
  const LegModel({
    required TextValueEntity distance,
    required TextValueEntity duration,
    required String endAddress,
    required LocationEntity endLocation,
    required String startAddress,
    required LocationEntity startLocation,
    required List<StepEntity> steps,
  }) : super(
    distance: distance,
    duration: duration,
    endAddress: endAddress,
    endLocation: endLocation,
    startAddress: startAddress,
    startLocation: startLocation,
    steps: steps,
  );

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
    required String text,
    required int value,
  }) : super(
    text: text,
    value: value,
  );

  factory TextValueModel.fromJson(Map<String, dynamic> json) {
    return TextValueModel(
      text: json['text'],
      value: json['value'],
    );
  }
}

class StepModel extends StepEntity {
  const StepModel({
    required TextValueEntity distance,
    required TextValueEntity duration,
    required LocationEntity endLocation,
    required String htmlInstructions,
    String? maneuver,
    required PolylineEntity polyline,
    required LocationEntity startLocation,
    required String travelMode,
  }) : super(
    distance: distance,
    duration: duration,
    endLocation: endLocation,
    htmlInstructions: htmlInstructions,
    maneuver: maneuver,
    polyline: polyline,
    startLocation: startLocation,
    travelMode: travelMode,
  );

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
    required String points,
  }) : super(
    points: points,
  );

  factory PolylineModel.fromJson(Map<String, dynamic> json) {
    return PolylineModel(
      points: json['points'],
    );
  }
}