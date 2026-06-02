import 'package:dartz/dartz.dart';
import '../../../../../../core/error/failures.dart';
import '../../../../../../core/usecases/usecase.dart';
import '../../data/models/CreateUserEmailBodyResponse.dart';
import '../repositories/organization_setting_repository.dart';

class CreateUserEmailUseCase
    implements UseCase<CreateUserEmailBodyResponse, String> {
  final OrganizationSettingRepository repository;
  CreateUserEmailUseCase(this.repository);

  @override
  Future<Either<Failure, CreateUserEmailBodyResponse>> call(
      String params) async {
    return await repository.createUserEmail(params);
  }
}
