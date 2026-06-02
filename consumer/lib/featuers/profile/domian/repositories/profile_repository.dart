import 'package:dartz/dartz.dart';
import 'package:tmo/featuers/profile/data/models/Profile_summary_response.dart';
import '../../../../core/error/failures.dart';
import '../../../signup/data/models/user/signup_response.dart';
import '../use_case/change_password_usecase.dart';
import '../use_case/consumer_profile_update_usecase.dart';

abstract class ProfileRepository {
  Future<Either<Failure, bool>> ChangePassword(ChangePasswordParams prams);
  Future<Either<Failure, SignupResponse>> updateProfileData(
      ProfileUpdateParams prams);
  Future<Either<Failure, ProfileSummaryResponse>> updateProfileSummary(String prams);
  Future<Either<Failure, ProfileSummaryResponse>> getProfileSummary();
  Future<Either<Failure, ProfileSummaryResponse>> deleteProfileSummary();
  Future<Either<Failure, bool>> signout();
  Future<Either<Failure, bool>> deleteAccount();
}
