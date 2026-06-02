import 'dart:convert';

UserProfileSettings userProfileSettingsFromJson(String str) =>
    UserProfileSettings.fromJson(json.decode(str));
String userProfileSettingsToJson(UserProfileSettings data) =>
    json.encode(data.toJson());

class UserProfileSettings {
  UserProfileSettings({
    num? id,
    bool? isDarkAppearance,
    num? distanceSettings,
    String? distanceMeasurementUnit,
    bool? tmoNotification,
  }) {
    _id = id;
    _isDarkAppearance = isDarkAppearance;
    _distanceSettings = distanceSettings;
    _distanceMeasurementUnit = distanceMeasurementUnit;
    _tmoNotification = tmoNotification;
  }

  UserProfileSettings.fromJson(dynamic json) {
    _id = json['id'];
    _isDarkAppearance = json['is_dark_appearance'];
    _distanceSettings = json['distance_settings'];
    _distanceMeasurementUnit = json['distance_measurement_unit'];
    _tmoNotification = json['tmo_notification'];
  }
  num? _id;
  bool? _isDarkAppearance;
  num? _distanceSettings;
  String? _distanceMeasurementUnit;
  bool? _tmoNotification;

  num? get id => _id;
  bool? get isDarkAppearance => _isDarkAppearance;
  num? get distanceSettings => _distanceSettings;
  String? get distanceMeasurementUnit => _distanceMeasurementUnit;
  bool? get tmoNotification => _tmoNotification;

// Setters

  set setIsDarkAppearance(bool? value) => _isDarkAppearance = value;
  set setDistanceSettings(int? value) => _distanceSettings = value;
  set setDistanceMeasurementUnit(String? value) =>
      _distanceMeasurementUnit = value;
  set setTmoNotification(bool? value) => _tmoNotification = value;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = _id;
    map['is_dark_appearance'] = _isDarkAppearance;
    map['distance_settings'] = _distanceSettings;
    map['distance_measurement_unit'] = _distanceMeasurementUnit;
    map['tmo_notification'] = _tmoNotification;
    return map;
  }
}
