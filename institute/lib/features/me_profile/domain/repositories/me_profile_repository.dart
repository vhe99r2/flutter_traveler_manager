import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../../verifyOtp/data/models/newResponse/OrganizationDetails.dart';

abstract class MeProfileRepository {
  Future<Either<Failure, OrganizationDetails>> getOrganizationDetail();
}
