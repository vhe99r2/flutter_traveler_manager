import 'package:dartz/dartz.dart';
import 'package:tmo_institution/features/organization_user/data/models/organization_user/Create_organization_user_response.dart';
import 'package:tmo_institution/features/organization_user/domain/repositories/organization_user_repository.dart';
import '../../../../../../core/error/failures.dart';
import '../../../../../../core/usecases/usecase.dart';

class DeleteOrganizationUserUsecase
    implements
        UseCase<CreateOrganizationUserResponse, DeleteOrganizationUserParams> {
  final OrganizationUserRepository repository;
  DeleteOrganizationUserUsecase(this.repository);

  @override
  Future<Either<Failure, CreateOrganizationUserResponse>> call(
      DeleteOrganizationUserParams params) async {
    return await repository.deleteOrganizationUser(params.deleteId);
  }
}

class DeleteOrganizationUserParams {
  final int deleteId;
  DeleteOrganizationUserParams({required this.deleteId});
}
