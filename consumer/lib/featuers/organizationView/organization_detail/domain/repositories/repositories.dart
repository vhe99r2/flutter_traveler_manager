import 'package:dartz/dartz.dart';
import 'package:tmo/core/error/failures.dart';
import 'package:tmo/featuers/organizationView/organization_detail/data/models/get_organization_detail_response.dart';
import 'package:tmo/featuers/organizationView/organization_detail/domain/usecases/follow_organization_detail_usercases.dart';
import 'package:tmo/featuers/organizationView/organization_detail/domain/usecases/get_organization_detail_usecases.dart';

import '../../../../sitePreview/data/models/FollowOrganisation.dart';

abstract class OrganizationDetailRepository {
  Future<Either<Failure, GetOrganizationDetailResponse>>
      onGetOrganizationDetail(GetOrganizationDetailParams params, int updateId);
  Future<Either<Failure, FollowOrganizationResponse>> onFollowOrganizationDetail(
      FollowOrganizationDetailParams params);
}
