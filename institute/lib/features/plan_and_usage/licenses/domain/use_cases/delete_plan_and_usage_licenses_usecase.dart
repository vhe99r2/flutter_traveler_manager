import 'package:dartz/dartz.dart';
import 'package:tmo_institution/features/plan_and_usage/licenses/data/models/create_licenses/PlanAndUsageLicensesresponse.dart';
import 'package:tmo_institution/features/plan_and_usage/licenses/domain/repositories/collection_plan_and_usage_licenses_repository.dart';
import '../../../../../../core/error/failures.dart';
import '../../../../../../core/usecases/usecase.dart';

class DeletePlanAndUsageLicensesUsecase
    implements
        UseCase<CreatePlanAndUsageLicensesResponse,
            DeletePlanAndUsageLicensesParams> {
  final PlanAndUsageLicensesRepository repository;
  DeletePlanAndUsageLicensesUsecase(this.repository);

  @override
  Future<Either<Failure, CreatePlanAndUsageLicensesResponse>> call(
      DeletePlanAndUsageLicensesParams params) async {
    return await repository.deletePlanAndUsageLicenses(params.deleteId);
  }
}

class DeletePlanAndUsageLicensesParams {
  final int deleteId;
  DeletePlanAndUsageLicensesParams({required this.deleteId});
}
