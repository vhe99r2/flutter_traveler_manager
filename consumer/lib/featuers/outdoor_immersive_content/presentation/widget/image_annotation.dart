import 'dart:math';
import 'package:ar_location_viewer/ar_annotation.dart';
import 'package:geolocator/geolocator.dart';
import 'package:vector_math/vector_math_64.dart' as vmath;
import 'dart:io';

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
    initialBearing = calculateBearing(userLat, userLon, position.latitude, position.longitude);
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
  double calculateBearing(
      double startLat,
      double startLng,
      double endLat,
      double endLng,
      ) {
    final lat1 = vmath.radians(startLat);
    final lon1 = vmath.radians(startLng);
    final lat2 = vmath.radians(endLat);
    final lon2 = vmath.radians(endLng);

    final dLon = lon2 - lon1;

    final y = sin(dLon) * cos(lat2);
    final x = cos(lat1) * sin(lat2) -
        sin(lat1) * cos(lat2) * cos(dLon);

    final bearing = atan2(y, x);

    return (vmath.degrees(bearing) + 360) % 360;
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