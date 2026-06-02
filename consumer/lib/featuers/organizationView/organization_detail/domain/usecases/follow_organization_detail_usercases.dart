import 'package:dartz/dartz.dart';
import 'package:tmo/core/error/failures.dart';
import 'package:tmo/core/usecases/usecase.dart';
import 'package:tmo/featuers/organizationView/organization_detail/domain/repositories/repositories.dart';
import 'package:tmo/featuers/signup/data/models/user/signup_response.dart';
import 'package:tmo/featuers/sitePreview/data/models/FollowOrganisation.dart';

class FollowOrganizationDetailUsecase
    implements UseCase<FollowOrganizationResponse, FollowOrganizationDetailParams> {
  final OrganizationDetailRepository repository;
  FollowOrganizationDetailUsecase(this.repository);

  @override
  Future<Either<Failure, FollowOrganizationResponse>> call(
      FollowOrganizationDetailParams params) {
    return repository.onFollowOrganizationDetail(params);
  }
}

class FollowOrganizationDetailParams {
  final String orgId;
  final String follow;
  FollowOrganizationDetailParams({required this.orgId, required this.follow});
  Map<String, dynamic> toJson() {
    return {
      'orgId': orgId,
      'follow': follow,
    };
  }
}
