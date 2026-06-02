import 'package:dartz/dartz.dart';
import '../../../../../../core/error/failures.dart';
import '../../../../../../core/usecases/usecase.dart';
import '../../data/models/CreateUserEmailBodyResponse.dart';
import '../repositories/organization_setting_repository.dart';

class GetUserEmailUseCase
    implements UseCase<CreateUserEmailBodyResponse, NoParams> {
  final OrganizationSettingRepository repository;
  GetUserEmailUseCase(this.repository);

  @override
  Future<Either<Failure, CreateUserEmailBodyResponse>> call(
      NoParams params) async {
    return await repository.getUserEmail();
  }
}