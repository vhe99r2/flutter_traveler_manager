import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:tmo_institution/features/plan_and_usage/licenses/data/models/create_licenses/PlanAndUsageLicensesresponse.dart';
import 'package:tmo_institution/features/plan_and_usage/licenses/domain/repositories/collection_plan_and_usage_licenses_repository.dart';
import '../../../../../../core/error/failures.dart';
import '../../../../../../core/usecases/usecase.dart';

class CreatePlanAndUsageLicensesUsecase
    implements
        UseCase<CreatePlanAndUsageLicensesResponse,
            CreatePlanAndUsageLicensesParams> {
  final PlanAndUsageLicensesRepository repository;
  CreatePlanAndUsageLicensesUsecase(this.repository);

  @override
  Future<Either<Failure, CreatePlanAndUsageLicensesResponse>> call(
      CreatePlanAndUsageLicensesParams params) async {
    return await repository.createPlanAndUsageLicenses(params);
  }
}

class CreatePlanAndUsageLicensesParams extends Equatable {
  final int memberDetailId;
  const CreatePlanAndUsageLicensesParams({required this.memberDetailId});

  Map<String, dynamic> toJson() => {
        "member_detail_id": memberDetailId,
      };

  @override
  List<Object?> get props => [memberDetailId];
}
