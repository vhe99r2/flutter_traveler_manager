import 'package:dartz/dartz.dart';
import 'package:tmo_institution/features/profile/data/models/ProfileDataResponse.dart';
import 'package:tmo_institution/features/profile/data/models/member/TeamMemberResponse.dart';
import 'package:tmo_institution/features/profile/domian/use_case/get_team_member_usecase.dart';
import '../../../../core/error/failures.dart';
import '../../../signup/data/models/user/signup_response.dart';
import '../../../signup/data/models/yourRole/your_role_data.dart';
import '../use_case/change_password_usecase.dart';
import '../use_case/institute_profile_update_usecase.dart';
import '../use_case/personal_setting_update_usecase.dart';

abstract class ProfileRepository {
  Future<Either<Failure, bool>> ChangePassword(ChangePasswordParams prams);
  Future<Either<Failure, SignupResponse>> updateProfileData(
      ProfileUpdateParams prams);
  Future<Either<Failure, ProfileDataResponse>> getProfileData();
  Future<Either<Failure, TeamMemberResponse>> getTeamMember(
      TeamMemberListParams params);
  Future<Either<Failure, YourRoleData>> getYourRoll();
  Future<Either<Failure, SignupResponse>> updateProfileSettingData(
      PersonalSettingParams prams);
  Future<Either<Failure, bool>> signout();
  Future<Either<Failure, bool>> deleteAccount();
}
