import 'package:dartz/dartz.dart';
import 'package:tmo_institution/features/organization_settings/data/models/orgDescription/CreateOrganizationDescriptionResponse.dart';
import '../../../../../../core/error/failures.dart';
import '../../../../../../core/usecases/usecase.dart';
import '../../data/models/CreateUserEmailBodyResponse.dart';
import '../repositories/organization_setting_repository.dart';

class GetOrgDescriptionUsecase
    implements UseCase<CreateOrganizationDescriptionResponse, NoParams> {
  final OrganizationSettingRepository repository;
  GetOrgDescriptionUsecase(this.repository);

  @override
  Future<Either<Failure, CreateOrganizationDescriptionResponse>> call(
      NoParams params) async {
    return await repository.getOrgDescription();
  }
}