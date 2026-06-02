import 'package:dartz/dartz.dart';
import 'package:tmo_institution/features/plan_and_usage/organization_plan_and_usage/data/models/organization_plan_and_usage/Create_organization_plan_and_usage_response.dart';
import 'package:tmo_institution/features/plan_and_usage/organization_plan_and_usage/domain/repositories/organization_plan_and_usage_repository.dart';
import '../../../../../../core/error/failures.dart';
import '../../../../../../core/usecases/usecase.dart';

class DeleteOrganizationPlanAndUsageUsecase
    implements
        UseCase<CreateOrganizationPlanAndUsageResponse,
            DeleteOrganizationPlanAndUsageParams> {
  final OrganizationPlanAndUsageRepository repository;
  DeleteOrganizationPlanAndUsageUsecase(this.repository);

  @override
  Future<Either<Failure, CreateOrganizationPlanAndUsageResponse>> call(
      DeleteOrganizationPlanAndUsageParams params) async {
    return await repository.deleteOrganizationPlanAndUsage(params.deleteId);
  }
}

class DeleteOrganizationPlanAndUsageParams {
  final int deleteId;
  DeleteOrganizationPlanAndUsageParams({required this.deleteId});
}
