import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:tmo_institution/features/organization_roles/data/models/OrganizationRoleResponse.dart';
import 'package:tmo_institution/features/organization_roles/domain/repositories/organization_role_repository.dart';
import '../../../../../core/error/failures.dart';
import '../../../../../core/usecases/usecase.dart';

class GetOrganizationRoleUsecase
    implements
        UseCase<OrganizationRoleResponse, OrganizationRoleCommonListParams> {
  final OrganizationRoleRepository repository;
  GetOrganizationRoleUsecase(this.repository);

  @override
  Future<Either<Failure, OrganizationRoleResponse>> call(
      OrganizationRoleCommonListParams params) async {
    return await repository.getOrganizationRole(params);
  }
}

class OrganizationRoleCommonListParams extends Equatable {
  final int page;
  final int pageSize;
  final String search;
  const OrganizationRoleCommonListParams(
      {required this.page, required this.pageSize, required this.search});

  Map<String, dynamic> toJson() =>
      {"page": page, "pageSize": pageSize, "search": search};

  @override
  List<Object?> get props => [page, pageSize, search];
}
