import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:tmo_institution/features/plan_and_usage/organization_plan_and_usage/data/models/OrganizationPlanAndUsageDetailResponse.dart';
import 'package:tmo_institution/features/plan_and_usage/organization_plan_and_usage/domain/repositories/organization_plan_and_usage_repository.dart';
import '../../../../../core/error/failures.dart';
import '../../../../../core/usecases/usecase.dart';

class GetOrganizationPlanAndUsageDetailUsecase
    implements
        UseCase<OrganizationPlanAndUsageDetailResponse,
            OrganizationPlanAndUsageDetailParams> {
  final OrganizationPlanAndUsageRepository repository;
  GetOrganizationPlanAndUsageDetailUsecase(this.repository);

  @override
  Future<Either<Failure, OrganizationPlanAndUsageDetailResponse>> call(
      OrganizationPlanAndUsageDetailParams params) async {
    return await repository.getOrganizationPlanAndUsageDetail(params);
  }
}

class OrganizationPlanAndUsageDetailParams extends Equatable {
  final int? id;

  const OrganizationPlanAndUsageDetailParams({required this.id});

  Map<String, dynamic> toJson() => {"id": id};

  @override
  List<Object?> get props => [id];
}
