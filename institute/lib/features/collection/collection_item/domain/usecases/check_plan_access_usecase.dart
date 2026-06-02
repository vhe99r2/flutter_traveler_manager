import 'package:dartz/dartz.dart';
import '../../../../../core/error/failures.dart';
import '../../../../../core/usecases/usecase.dart';
import '../../../../signup/data/models/user/signup_response.dart';
import '../../data/models/check_plan_access/check_plan_access_response.dart';
import '../repositories/collection_item_repository.dart';

class CheckPlanAccessUsecase
    implements UseCase<CheckPlanAccessResponse, String> {
  final CollectionItemRepository repository;
  CheckPlanAccessUsecase(this.repository);

  @override
  Future<Either<Failure, CheckPlanAccessResponse>> call(
      String params) async {
    return await repository.checkPlanAccess(params);
  }
}

