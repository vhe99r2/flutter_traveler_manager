import 'package:dartz/dartz.dart';

import 'package:tmo_institution/features/organization_dashboard/domain/usecases/get_organization_dashboard_list_usecase.dart';
import 'package:tmo_institution/features/signup/data/models/user/signup_response.dart';

import '../../../../../core/error/failures.dart';
import '../../data/models/organization_dashboard/Organization_dashboard_response.dart';

abstract class OrganizationDashboardRepository {
  Future<Either<Failure, OrganizationDashboardResponse>>
      getOrganizationDashboardList(OrganizationDashboardListParams params);

  Future<Either<Failure, SignupResponse>> deleteOrganizationDashboard(
      String id);
}
