import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:tmo_institution/features/plan_and_usage/licenses/data/models/PlanAndUsageLicensesResponse.dart';
import 'package:tmo_institution/features/plan_and_usage/licenses/domain/repositories/collection_plan_and_usage_licenses_repository.dart';
import 'package:tmo_institution/features/plan_and_usage/licenses/domain/use_cases/create_plan_and_usage_licenses_usecase.dart';
import '../../../../../core/error/failures.dart';
import '../../../../../core/usecases/usecase.dart';

class GetPlanAndUsageLicensesUsecase
    implements
        UseCase<PlanAndUsageLicensesResponse,
            PlanAndUsageLicensesCommonListParams> {
  final PlanAndUsageLicensesRepository repository;
  GetPlanAndUsageLicensesUsecase(this.repository);

  @override
  Future<Either<Failure, PlanAndUsageLicensesResponse>> call(
      PlanAndUsageLicensesCommonListParams params) async {
    return await repository.getPlanAndUsageLicenses(params);
  }
}

class PlanAndUsageLicensesCommonListParams extends Equatable {
  final int page;
  final int pageSize;
  final String search;
  const PlanAndUsageLicensesCommonListParams(
      {required this.page, required this.pageSize, required this.search});

  Map<String, dynamic> toJson() =>
      {"page": page, "pageSize": pageSize, "search": search};

  @override
  List<Object?> get props => [page, pageSize, search];
}

class UpdateCommonListParams extends Equatable {
  final CreatePlanAndUsageLicensesParams updatedData;
  final int updateId;

  const UpdateCommonListParams(
      {required this.updatedData, required this.updateId});

  @override
  List<Object?> get props => [updatedData, updateId];
}
