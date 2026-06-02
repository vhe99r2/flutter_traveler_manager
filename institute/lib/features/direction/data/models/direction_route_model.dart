import 'package:tmo_institution/features/direction/domain/entities/direction_steps.dart';

class DirectionRouteModel extends DirectionRouteEntity {
  DirectionRouteModel({
    required super.steps,
    required super.overviewPolyline,
    required super.summary,
  });

  factory DirectionRouteModel.fromJson(Map<String, dynamic> json) {
    final legs = json['legs'] as List;
    final steps = legs[0]['steps'] as List;

    return DirectionRouteModel(
      steps: steps.map((step) => DirectionStepModel.fromJson(step)).toList(),
      overviewPolyline: json['overview_polyline']['points'],
      summary: json['summary'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'legs': [
        {
          'steps': steps
              .map((step) => (step as DirectionStepModel).toJson())
              .toList(),
        }
      ],
      'overview_polyline': {'points': overviewPolyline},
      'summary': summary,
    };
  }
}

class DirectionStepModel extends DirectionStepEntity {
  DirectionStepModel({
    required super.distance,
    required super.duration,
    required LocationModel super.startLocation,
    required LocationModel super.endLocation,
    required super.htmlInstructions,
    required super.polyline,
    required super.travelMode,
  });

  factory DirectionStepModel.fromJson(Map<String, dynamic> json) {
    return DirectionStepModel(
      distance: json['distance']['text'],
      duration: json['duration']['text'],
      startLocation: LocationModel.fromJson(json['start_location']),
      endLocation: LocationModel.fromJson(json['end_location']),
      htmlInstructions: json['html_instructions'],
      polyline: json['polyline']['points'],
      travelMode: json['travel_mode'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'distance': {'text': distance},
      'duration': {'text': duration},
      'start_location': (startLocation as LocationModel).toJson(),
      'end_location': (endLocation as LocationModel).toJson(),
      'html_instructions': htmlInstructions,
      'polyline': {'points': polyline},
      'travel_mode': travelMode,
    };
  }
}

class LocationModel extends LocationEntity {
  LocationModel({
    required super.lat,
    required super.lng,
  });

  factory LocationModel.fromJson(Map<String, dynamic> json) {
    return LocationModel(
      lat: json['lat'].toDouble(),
      lng: json['lng'].toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'lat': lat,
      'lng': lng,
    };
  }
}
