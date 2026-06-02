import 'package:dartz/dartz.dart';
import 'package:tmo/featuers/me_profile/data/models/ProfileResponse.dart';
import '../../../../core/error/failures.dart';
import '../../../verifyOtp/data/models/ConsumerVerifyData.dart';


abstract class MeProfileRepository {
  Future<Either<Failure, ConsumerVerifyData>> getOrganizationDetail();
  Future<Either<Failure,ProfileResponse>> getProfileData();

}
