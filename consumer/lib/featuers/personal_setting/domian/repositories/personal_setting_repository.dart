import 'package:dartz/dartz.dart';
import 'package:tmo/featuers/personal_setting/domian/use_case/personal_setting_update_usecase.dart';
import 'package:tmo/featuers/signup/data/models/user/signup_response.dart';
import '../../../../core/error/failures.dart';



abstract class PersonalSettingRepository {
  Future<Either<Failure, SignupResponse>> updatePersonalSettingData(
      PersonalSettingParams prams);
}
