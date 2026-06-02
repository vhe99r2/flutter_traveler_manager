class DirectionRouteEntity {
  final List<DirectionStepEntity> steps;
  final String overviewPolyline;
  final String summary;

  DirectionRouteEntity({
    required this.steps,
    required this.overviewPolyline,
    required this.summary,
  });
}

class DirectionStepEntity {
  final String distance;
  final String duration;
  final LocationEntity startLocation;
  final LocationEntity endLocation;
  final String htmlInstructions;
  final String polyline;
  final String travelMode;

  DirectionStepEntity({
    required this.distance,
    required this.duration,
    required this.startLocation,
    required this.endLocation,
    required this.htmlInstructions,
    required this.polyline,
    required this.travelMode,
  });
}

class LocationEntity {
  final double lat;
  final double lng;

  LocationEntity({
    required this.lat,
    required this.lng,
  });
}
