import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:tmo_institution/features/plan_and_usage/organization_plan_and_usage/data/models/data_usage/Data_usage_detail_response.dart';
import 'package:tmo_institution/features/plan_and_usage/organization_plan_and_usage/domain/repositories/organization_plan_and_usage_repository.dart';
import '../../../../../core/error/failures.dart';
import '../../../../../core/usecases/usecase.dart';
import '../../data/models/user_plans/plan_usage_response.dart';


class GetOrganizationDataUsageUsecase
    implements
        UseCase<DataUsageDetailResponse, NoParams> {
  final OrganizationPlanAndUsageRepository repository;
  GetOrganizationDataUsageUsecase(this.repository);

  @override
  Future<Either<Failure, DataUsageDetailResponse>> call(NoParams params) async {
    return await repository.getOrganizationDataUsage();
  }
}


