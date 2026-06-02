import 'package:equatable/equatable.dart';

// Domain Layer (Entities)

class DirectionsEntity extends Equatable {
  final List<WaypointEntity> geocodedWaypoints;
  final List<RouteEntity> routes;
  final String status;

  const DirectionsEntity({
    required this.geocodedWaypoints,
    required this.routes,
    required this.status,
  });

  @override
  List<Object?> get props => [geocodedWaypoints, routes, status];
}

class WaypointEntity extends Equatable {
  final String geocoderStatus;
  final String placeId;
  final List<String> types;

  const WaypointEntity({
    required this.geocoderStatus,
    required this.placeId,
    required this.types,
  });

  @override
  List<Object?> get props => [geocoderStatus, placeId, types];
}

class RouteEntity extends Equatable {
  final BoundsEntity bounds;
  final String copyrights;
  final List<LegEntity> legs;
  final PolylineEntity overviewPolyline;
  final String summary;
  final List<String> warnings;
  final List<int> waypointOrder;

  const RouteEntity({
    required this.bounds,
    required this.copyrights,
    required this.legs,
    required this.overviewPolyline,
    required this.summary,
    required this.warnings,
    required this.waypointOrder,
  });

  @override
  List<Object?> get props => [bounds, copyrights, legs, overviewPolyline, summary, warnings, waypointOrder];
}

class BoundsEntity extends Equatable {
  final LocationEntity northeast;
  final LocationEntity southwest;

  const BoundsEntity({
    required this.northeast,
    required this.southwest,
  });

  @override
  List<Object?> get props => [northeast, southwest];
}

class LocationEntity extends Equatable {
  final double lat;
  final double lng;

  const LocationEntity({
    required this.lat,
    required this.lng,
  });

  @override
  List<Object?> get props => [lat, lng];
}

class LegEntity extends Equatable {
  final TextValueEntity distance;
  final TextValueEntity duration;
  final String endAddress;
  final LocationEntity endLocation;
  final String startAddress;
  final LocationEntity startLocation;
  final List<StepEntity> steps;

  const LegEntity({
    required this.distance,
    required this.duration,
    required this.endAddress,
    required this.endLocation,
    required this.startAddress,
    required this.startLocation,
    required this.steps,
  });

  @override
  List<Object?> get props => [distance, duration, endAddress, endLocation, startAddress, startLocation, steps];
}

class TextValueEntity extends Equatable {
  final String text;
  final int value;

  const TextValueEntity({
    required this.text,
    required this.value,
  });

  @override
  List<Object?> get props => [text, value];
}

class StepEntity extends Equatable {
  final TextValueEntity distance;
  final TextValueEntity duration;
  final LocationEntity endLocation;
  final String htmlInstructions;
  final String? maneuver;
  final PolylineEntity polyline;
  final LocationEntity startLocation;
  final String travelMode;

  const StepEntity({
    required this.distance,
    required this.duration,
    required this.endLocation,
    required this.htmlInstructions,
    this.maneuver,
    required this.polyline,
    required this.startLocation,
    required this.travelMode,
  });

  @override
  List<Object?> get props => [distance, duration, endLocation, htmlInstructions, maneuver, polyline, startLocation, travelMode];
}

class PolylineEntity extends Equatable {
  final String points;

  const PolylineEntity({
    required this.points,
  });

  @override
  List<Object?> get props => [points];
}