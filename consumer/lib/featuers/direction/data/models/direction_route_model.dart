
import '../../domain/entities/direction_steps.dart';

class DirectionRouteModel extends DirectionRouteEntity {
  DirectionRouteModel({
    required List<DirectionStepEntity> steps,
    required String overviewPolyline,
    required String summary,
  }) : super(
          steps: steps,
          overviewPolyline: overviewPolyline,
          summary: summary,
        );

  factory DirectionRouteModel.fromJson(Map<String, dynamic> json) {
    final legs = json['legs'] as List;
    final steps = legs[0]['steps'] as List;

    return DirectionRouteModel(
      steps: steps
          .map((step) => DirectionStepModel.fromJson(step))
          .toList(),
      overviewPolyline: json['overview_polyline']['points'],
      summary: json['summary'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'legs': [
        {
          'steps': steps.map((step) => (step as DirectionStepModel).toJson()).toList(),
        }
      ],
      'overview_polyline': {'points': overviewPolyline},
      'summary': summary,
    };
  }
}

class DirectionStepModel extends DirectionStepEntity {
  DirectionStepModel({
    required String distance,
    required String duration,
    required LocationModel startLocation,
    required LocationModel endLocation,
    required String htmlInstructions,
    required String polyline,
    required String travelMode,
  }) : super(
          distance: distance,
          duration: duration,
          startLocation: startLocation,
          endLocation: endLocation,
          htmlInstructions: htmlInstructions,
          polyline: polyline,
          travelMode: travelMode,
        );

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
    required double lat,
    required double lng,
  }) : super(lat: lat, lng: lng);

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
