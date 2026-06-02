import 'package:dartz/dartz.dart';
import 'package:tmo_institution/core/error/failures.dart';
import 'package:tmo_institution/features/profile/data/models/ProfileDataResponse.dart';
import 'package:tmo_institution/features/profile/data/models/member/TeamMemberResponse.dart';
import 'package:tmo_institution/features/profile/domian/repositories/profile_repository.dart';
import 'package:tmo_institution/features/profile/domian/use_case/get_team_member_usecase.dart';
import 'package:tmo_institution/features/profile/domian/use_case/institute_profile_update_usecase.dart';
import 'package:tmo_institution/features/profile/domian/use_case/personal_setting_update_usecase.dart';
import 'package:tmo_institution/features/signup/data/models/user/signup_response.dart';
import 'package:tmo_institution/features/signup/data/models/yourRole/your_role_data.dart';

import '../../../../core/constant/strings.dart';
import '../../../../core/network/network_info.dart';
import '../../../signup/data/models/yourRole/your_role_response.dart';
import '../../domian/use_case/change_password_usecase.dart';
import '../data_sources/local/profile_local_data_source.dart';
import '../data_sources/remote/profile_remote_data_source.dart.dart';

typedef _DataSourceChooser = Future<ProfileDataResponse> Function();
typedef _UpdateDataSourceChooser = Future<SignupResponse> Function();
typedef _GetTeamMemberDataSourceChooser = Future<TeamMemberResponse> Function();
typedef _YoreRoleDataSourceChooser = Future<YourRoleResponse> Function();

class ProfileRepositoryImpl implements ProfileRepository {

  final ProfileLocalDetailSource localDataSource;
  final ProfileRemoteDetailSource remoteDataSource;
  final NetworkInfo networkInfo;

  ProfileRepositoryImpl({required this.localDataSource, required this.remoteDataSource,required this.networkInfo});

  @override
  Future<Either<Failure, bool>> ChangePassword(ChangePasswordParams prams) async {

    String email = await localDataSource.getEmail();

    try {
      final success = await remoteDataSource.ChangePassword(prams, email);
      return Right(success);
    } on Failure catch (failure) {
      return Left(failure);
    }

  }

  @override
  Future<Either<Failure, SignupResponse>> updateProfileData(ProfileUpdateParams prams) async{

    try {

      final success = await remoteDataSource.updateProfileData(prams);
      return Right(success);
    } on Failure catch (failure) {
      return Left(failure);
    }


  }

  Future<Either<Failure, ProfileDataResponse>> _authenticate(
      _DataSourceChooser getDataSource,
      ) async {
    if (await networkInfo.isConnected) {
      try {
        final remoteResponse = await getDataSource();

        return Right(remoteResponse);
      } on Failure catch (failure) {
        return Left(failure);
      }
    } else {
      return Left(NetworkFailure(networkErrorMessage));
    }
  }


  @override
  Future<Either<Failure, ProfileDataResponse>> getProfileData() async{
    if (await networkInfo.isConnected) {
      return await _authenticate(() {
        return remoteDataSource.getProfileData();
      });
    }  else {
     
      return Left(NetworkFailure(networkErrorMessage));
    }
  }



  @override
  Future<Either<Failure, TeamMemberResponse>> getTeamMember(TeamMemberListParams params) async{
    if (await networkInfo.isConnected) {
      return await _getTeamMember(() {
        return remoteDataSource.getTeamMemberList(params);
      });
    }  else {
     
      return Left(NetworkFailure(networkErrorMessage));
    }
  }


  Future<Either<Failure, TeamMemberResponse>> _getTeamMember(
      _GetTeamMemberDataSourceChooser getDataSource,
      ) async {
    if (await networkInfo.isConnected) {
      try {
        final remoteResponse = await getDataSource();

        return Right(remoteResponse);
      } on Failure catch (failure) {
        return Left(failure);
      }
    } else {
      return Left(NetworkFailure(networkErrorMessage));
    }
  }

  @override
  Future<Either<Failure, YourRoleData>> getYourRoll() async {
    if (await networkInfo.isConnected) {
      return await _yourRole(() {
        return remoteDataSource.getYourRole();
      });
    } else {
     
      return Left(NetworkFailure(networkErrorMessage));
    }
  }

  Future<Either<Failure, YourRoleData>> _yourRole(
      _YoreRoleDataSourceChooser getDataSource,
      ) async {
    if (await networkInfo.isConnected) {
      try {
        final remoteResponse = await getDataSource();
        return Right(remoteResponse.data!);
      } on Failure catch (failure) {
        return Left(failure);
      }
    } else {
      return Left(NetworkFailure(
          "No internet connection. Please check your Wi-Fi or network and try again."));
    }
  }

  @override
  Future<Either<Failure, SignupResponse>> updateProfileSettingData(PersonalSettingParams prams) async {

    try {

      final success = await remoteDataSource.updateProfileSettingData(prams);
      return Right(success);
    } on Failure catch (failure) {
      return Left(failure);
    }

  }

  @override
  Future<Either<Failure, bool>> signout() async{

    try {
      final success = await remoteDataSource.signout();
      return Right(success);
    } on Failure catch (failure) {
      return Left(failure);
    }
  }

  @override
  Future<Either<Failure, bool>> deleteAccount() async{
    try {
      final success = await remoteDataSource.deleteAccount();
      return Right(success);
    } on Failure catch (failure) {
      return Left(failure);
    }
  }
}
