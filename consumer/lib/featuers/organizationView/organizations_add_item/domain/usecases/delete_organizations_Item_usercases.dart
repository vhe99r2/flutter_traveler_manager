import 'package:dartz/dartz.dart';
import 'package:tmo/core/error/failures.dart';
import 'package:tmo/core/usecases/usecase.dart';
import 'package:tmo/featuers/organizationView/organizations_add_item/domain/repositories/repositories.dart';
import 'package:tmo/featuers/signup/data/models/user/signup_response.dart';

class DeleteOrganizationsAddItemUsecase
    implements UseCase<SignupResponse, DeleteOrganizationsAddItemParams> {
  final OrganizationsAddItemRepository repository;
  DeleteOrganizationsAddItemUsecase(this.repository);

  @override
  Future<Either<Failure, SignupResponse>> call(
      DeleteOrganizationsAddItemParams params) {
    return repository.onDeleteOrganizationsAddItem(
        params, params.colleactionId);
  }
}

class DeleteOrganizationsAddItemParams {
  final int colleactionId;
  DeleteOrganizationsAddItemParams({required this.colleactionId});
}
