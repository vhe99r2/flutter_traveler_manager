import 'package:dartz/dartz.dart';
import 'package:tmo/core/error/failures.dart';
import 'package:tmo/featuers/personal_setting/domian/use_case/personal_setting_update_usecase.dart';

import '../../../signup/data/models/user/signup_response.dart';
import '../../domian/repositories/personal_setting_repository.dart';
import '../data_sources/remote/personal_setting_remote_data_source.dart.dart';


class PersonalSettingRepositoryImpl implements PersonalSettingRepository {
  final PersonalSettingRemoteDetailSource remoteDataSource;

  PersonalSettingRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<Failure, SignupResponse>> updatePersonalSettingData(
      PersonalSettingParams prams) async {
    try {
      final success = await remoteDataSource.updatePersonalSettingData(prams);
      return Right(success);
    } on Failure catch (failure) {
      return Left(failure);
    }
  }
}
