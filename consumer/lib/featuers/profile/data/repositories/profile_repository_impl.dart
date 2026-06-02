import 'package:dartz/dartz.dart';
import 'package:tmo/core/error/failures.dart';
import 'package:tmo/featuers/profile/data/models/Profile_summary_response.dart';
import 'package:tmo/featuers/profile/domian/use_case/consumer_profile_update_usecase.dart';
import 'package:tmo/featuers/signup/data/models/user/signup_response.dart';
import '../../domian/repositories/profile_repository.dart';
import '../../domian/use_case/change_password_usecase.dart';
import '../data_sources/local/profile_local_data_source.dart';
import '../data_sources/remote/profile_remote_data_source.dart.dart';

class ProfileRepositoryImpl implements ProfileRepository {

  final ProfileLocalDetailSource localDataSource;
  final ProfileRemoteDetailSource remoteDataSource;

  ProfileRepositoryImpl({required this.localDataSource, required this.remoteDataSource});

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
      final  success = await remoteDataSource.updateProfileData(prams);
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

  @override
  Future<Either<Failure, ProfileSummaryResponse>> deleteProfileSummary() async{
    try {
      final success = await remoteDataSource.deleteProfileSummary();
      return Right(success);
    } on Failure catch (failure) {
      return Left(failure);
    }
  }

  @override
  Future<Either<Failure, ProfileSummaryResponse>> getProfileSummary() async{
    try {
      final success = await remoteDataSource.getProfileSummary();
      return Right(success);
    } on Failure catch (failure) {
      return Left(failure);
    }
  }

  @override
  Future<Either<Failure, ProfileSummaryResponse>> updateProfileSummary(String prams) async{
    try {
      final success = await remoteDataSource.updateProfileSummary(prams);
      return Right(success);
    } on Failure catch (failure) {
      return Left(failure);
    }
  }

}
