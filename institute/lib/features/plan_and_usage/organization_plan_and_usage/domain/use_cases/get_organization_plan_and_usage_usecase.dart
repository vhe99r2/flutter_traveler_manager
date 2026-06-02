import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:tmo_institution/features/plan_and_usage/organization_plan_and_usage/domain/repositories/organization_plan_and_usage_repository.dart';
import '../../../../../core/error/failures.dart';
import '../../../../../core/usecases/usecase.dart';
import '../../data/models/user_plans/plan_usage_response.dart';


class GetOrganizationPlanAndUsageUsecase
    implements
        UseCase<PlanUsageResponse, NoParams> {
  final OrganizationPlanAndUsageRepository repository;
  GetOrganizationPlanAndUsageUsecase(this.repository);

  @override
  Future<Either<Failure, PlanUsageResponse>> call(NoParams params) async {
    return await repository.getOrganizationUsagePlan();
  }
}

class OrganizationPlanAndUsageCommonListParams extends Equatable {
  final int page;
  final int pageSize;
  final String search;
  const OrganizationPlanAndUsageCommonListParams(
      {required this.page, required this.pageSize, required this.search});

  Map<String, dynamic> toJson() =>
      {"page": page, "pageSize": pageSize, "search": search};

  @override
  List<Object?> get props => [page, pageSize, search];
}
