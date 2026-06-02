import 'package:dartz/dartz.dart';
import 'package:tmo_institution/features/organization_settings/data/models/orgDescription/CreateOrganizationDescriptionResponse.dart';
import '../../../../../../core/error/failures.dart';
import '../../../../../../core/usecases/usecase.dart';
import '../../data/models/CreateUserEmailBodyResponse.dart';
import '../repositories/organization_setting_repository.dart';

class CreateOrganizationDescriptionUsecase
    implements UseCase<CreateOrganizationDescriptionResponse, String> {
  final OrganizationSettingRepository repository;
  CreateOrganizationDescriptionUsecase(this.repository);

  @override
  Future<Either<Failure, CreateOrganizationDescriptionResponse>> call(
      String params) async {
    return await repository.createOrganizationDescription(params);
  }
}
