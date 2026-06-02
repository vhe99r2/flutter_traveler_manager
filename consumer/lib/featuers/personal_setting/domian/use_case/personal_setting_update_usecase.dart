import 'package:dartz/dartz.dart';
import '../../../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../../../signup/data/models/user/signup_response.dart';
import '../repositories/personal_setting_repository.dart';

class PersonalSettingUpdateUsecase
    implements UseCase<SignupResponse, PersonalSettingParams> {
  final PersonalSettingRepository repository;

  PersonalSettingUpdateUsecase(this.repository);

  @override
  Future<Either<Failure, SignupResponse>> call(
      PersonalSettingParams params) async {
    return await repository.updatePersonalSettingData(params);
  }
}

class PersonalSettingParams {
  final bool? isDarkAppearance;
  final int? distanceSettings;
  final String? distanceMeasurementUnit;
  final bool? tmoNotifications;

  PersonalSettingParams({
    this.isDarkAppearance,
    this.distanceSettings,
    this.distanceMeasurementUnit,
    this.tmoNotifications,
  });

  factory PersonalSettingParams.fromJson(Map<String, dynamic> json) {
    return PersonalSettingParams(
      isDarkAppearance: json['is_dark_appearance'],
      distanceSettings: json['distance_settings'],
      distanceMeasurementUnit: json['distance_measurement_unit'],
      tmoNotifications: json['tmo_notifications'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'is_dark_appearance': isDarkAppearance,
      'distance_settings': distanceSettings,
      'distance_measurement_unit': distanceMeasurementUnit,
      'tmo_notifications': tmoNotifications,
    };
  }
}
