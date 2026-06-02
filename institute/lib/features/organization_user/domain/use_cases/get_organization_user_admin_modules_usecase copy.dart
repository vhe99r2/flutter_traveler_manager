import 'package:dartz/dartz.dart';
import 'package:tmo_institution/features/organization_permission_sets/data/models/AdminModuleResponse.dart';
import 'package:tmo_institution/features/organization_user/domain/repositories/organization_user_repository.dart';
import '../../../../../core/error/failures.dart';
import '../../../../../core/usecases/usecase.dart';

class GetOrganizationUserAdminModulesUsecase
    implements UseCase<AdminModuleResponse, NoParams> {
  final OrganizationUserRepository repository;
  GetOrganizationUserAdminModulesUsecase(this.repository);

  @override
  Future<Either<Failure, AdminModuleResponse>> call(NoParams params) async {
    return await repository.getOrganizationUserAdminModules(params);
  }
}
