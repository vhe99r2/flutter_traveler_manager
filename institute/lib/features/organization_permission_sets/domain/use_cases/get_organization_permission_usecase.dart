import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:tmo_institution/features/organization_permission_sets/data/models/OrganizationPermissionResponse.dart';
import 'package:tmo_institution/features/organization_permission_sets/domain/repositories/organization_permission_repository.dart';
import '../../../../../core/error/failures.dart';
import '../../../../../core/usecases/usecase.dart';

class GetOrganizationPermissionUsecase
    implements
        UseCase<OrganizationPermissionResponse,
            OrganizationPermissionCommonListParams> {
  final OrganizationPermissionRepository repository;
  GetOrganizationPermissionUsecase(this.repository);

  @override
  Future<Either<Failure, OrganizationPermissionResponse>> call(
      OrganizationPermissionCommonListParams params) async {
    return await repository.getOrganizationPermission(params);
  }
}

class OrganizationPermissionCommonListParams extends Equatable {
  final int page;
  final int pageSize;
  final String search;
  const OrganizationPermissionCommonListParams(
      {required this.page, required this.pageSize, required this.search});

  Map<String, dynamic> toJson() =>
      {"page": page, "pageSize": pageSize, "search": search};

  @override
  List<Object?> get props => [page, pageSize, search];
}
