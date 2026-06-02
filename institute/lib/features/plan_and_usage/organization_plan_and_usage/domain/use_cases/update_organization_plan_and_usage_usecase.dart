import 'package:dartz/dartz.dart';
import 'package:tmo_institution/features/plan_and_usage/organization_plan_and_usage/data/models/organization_plan_and_usage/Create_organization_plan_and_usage_response.dart';
import 'package:tmo_institution/features/plan_and_usage/organization_plan_and_usage/domain/repositories/organization_plan_and_usage_repository.dart';
import 'package:tmo_institution/features/plan_and_usage/organization_plan_and_usage/domain/use_cases/create_organization_plan_and_usage_usecase.dart';
import '../../../../../../core/error/failures.dart';
import '../../../../../../core/usecases/usecase.dart';

class UpdateOrganizationPlanAndUsageUsecase
    implements
        UseCase<CreateOrganizationPlanAndUsageResponse,
            UpdateOrganizationPlanAndUsageParams> {
  final OrganizationPlanAndUsageRepository repository;
  UpdateOrganizationPlanAndUsageUsecase(this.repository);

  @override
  Future<Either<Failure, CreateOrganizationPlanAndUsageResponse>> call(
      UpdateOrganizationPlanAndUsageParams params) async {
    return await repository.updateOrganizationPlanAndUsage(
        params.updatedData, params.updateId);
  }
}

class UpdateOrganizationPlanAndUsageParams {
  final CreateOrganizationPlanAndUsageParams updatedData;
  final int updateId;
  UpdateOrganizationPlanAndUsageParams(
      {required this.updatedData, required this.updateId});
}
