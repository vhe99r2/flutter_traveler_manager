class LatLng {
  const LatLng(double latitude, double longitude)
      : assert(latitude != null),
        assert(longitude != null),
        latitude =
        (latitude < -90.0 ? -90.0 : (90.0 < latitude ? 90.0 : latitude)),
        longitude = (longitude + 180.0) % 360.0 - 180.0;

  final double latitude;
  final double longitude;

  Object toJson() => <double>[latitude, longitude];

  static LatLng? fromJson(Object? json) {
    if (json == null) return null;
    assert(json is List && json.length == 2);
    final list = json as List;
    return LatLng(list[0], list[1]);
  }

  @override
  String toString() => '$runtimeType($latitude, $longitude)';

  @override
  bool operator ==(Object o) =>
      o is LatLng && o.latitude == latitude && o.longitude == longitude;

  @override
  int get hashCode => Object.hash(latitude, longitude);
}
