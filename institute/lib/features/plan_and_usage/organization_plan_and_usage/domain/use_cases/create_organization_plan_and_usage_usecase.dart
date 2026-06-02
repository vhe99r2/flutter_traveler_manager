import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:tmo_institution/features/plan_and_usage/organization_plan_and_usage/data/models/organization_plan_and_usage/Create_organization_plan_and_usage_response.dart';
import 'package:tmo_institution/features/plan_and_usage/organization_plan_and_usage/domain/repositories/organization_plan_and_usage_repository.dart';
import '../../../../../../core/error/failures.dart';
import '../../../../../../core/usecases/usecase.dart';

class CreateOrganizationPlanAndUsageUsecase
    implements
        UseCase<CreateOrganizationPlanAndUsageResponse,
            CreateOrganizationPlanAndUsageParams> {
  final OrganizationPlanAndUsageRepository repository;
  CreateOrganizationPlanAndUsageUsecase(this.repository);

  @override
  Future<Either<Failure, CreateOrganizationPlanAndUsageResponse>> call(
      CreateOrganizationPlanAndUsageParams params) async {
    return await repository.createOrganizationPlanAndUsage(params);
  }
}

class CreateOrganizationPlanAndUsageParams extends Equatable {
  final String name;
  final String description;
  final List<Map<String, dynamic>> modulePlanAndUsages;

  const CreateOrganizationPlanAndUsageParams({
    required this.name,
    required this.description,
    required this.modulePlanAndUsages,
  });

  Map<String, dynamic> toJson() => {
        "name": name,
        "description": description,
        "module_PlanAndUsages": modulePlanAndUsages,
      };

  @override
  List<Object?> get props => [name, description, modulePlanAndUsages];
}
