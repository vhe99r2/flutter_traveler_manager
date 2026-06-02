import 'package:dartz/dartz.dart';
import 'package:tmo_institution/features/signup/data/models/user/signup_response.dart';
import '../../../../../../core/error/failures.dart';
import '../../../../../../core/usecases/usecase.dart';
import '../../data/models/CreateUserEmailBodyResponse.dart';
import '../repositories/organization_setting_repository.dart';

class DeleteOrganizationDescriptionUsecase
    implements UseCase<SignupResponse, NoParams> {
  final OrganizationSettingRepository repository;
  DeleteOrganizationDescriptionUsecase(this.repository);

  @override
  Future<Either<Failure, SignupResponse>> call(
      NoParams params) async {
    return await repository.deleteOrgDescription();
  }
}
