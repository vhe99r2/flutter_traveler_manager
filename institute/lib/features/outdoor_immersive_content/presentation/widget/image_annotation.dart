
import 'package:ar_location_viewer/ar_annotation.dart';
import 'package:geolocator/geolocator.dart';
import 'dart:math';

class ImageAnnotation extends ArAnnotation {
  final String imageUrl;
  double initialBearing = 0.0;
  double initialDistance = 0.0;
  bool isAnchored = false;

  ImageAnnotation({
    required super.uid,
    required super.position,
    required this.imageUrl,
  });

  void initializeBearingAndDistance(double userLat, double userLon) {
    initialBearing = _calculateBearing(userLat, userLon, position.latitude, position.longitude);
    initialDistance = _calculateDistance(userLat, userLon, position.latitude, position.longitude);
    isAnchored = true;
  }

  double _calculateBearing(double lat1, double lon1, double lat2, double lon2) {
    final double phi1 = lat1 * pi / 180;
    final double phi2 = lat2 * pi / 180;
    final double deltaLambda = (lon2 - lon1) * pi / 180;

    final y = sin(deltaLambda) * cos(phi2);
    final x = cos(phi1) * sin(phi2) -
        sin(phi1) * cos(phi2) * cos(deltaLambda);

    final theta = atan2(y, x);
    return (theta * 180 / pi + 360) % 360;
  }

  double _calculateDistance(double lat1, double lon1, double lat2, double lon2) {
    const double R = 6371000; // Earth's radius in meters
    final double phi1 = lat1 * pi / 180;
    final double phi2 = lat2 * pi / 180;
    final double deltaPhi = (lat2 - lat1) * pi / 180;
    final double deltaLambda = (lon2 - lon1) * pi / 180;

    final double a = sin(deltaPhi / 2) * sin(deltaPhi / 2) +
        cos(phi1) * cos(phi2) * sin(deltaLambda / 2) * sin(deltaLambda / 2);
    final double c = 2 * atan2(sqrt(a), sqrt(1 - a));

    return R * c; // Distance in meters
  }
}