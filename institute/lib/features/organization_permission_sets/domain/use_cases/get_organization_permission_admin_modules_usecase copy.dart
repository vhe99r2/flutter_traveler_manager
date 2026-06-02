import 'package:dartz/dartz.dart';
import 'package:tmo_institution/features/organization_permission_sets/data/models/AdminModuleResponse.dart';
import 'package:tmo_institution/features/organization_permission_sets/domain/repositories/organization_permission_repository.dart';
import '../../../../../core/error/failures.dart';
import '../../../../../core/usecases/usecase.dart';

class GetOrganizationPermissionAdminModulesUsecase
    implements UseCase<AdminModuleResponse, NoParams> {
  final OrganizationPermissionRepository repository;
  GetOrganizationPermissionAdminModulesUsecase(this.repository);

  @override
  Future<Either<Failure, AdminModuleResponse>> call(NoParams params) async {
    return await repository.getOrganizationPermissionAdminModules(params);
  }
}
