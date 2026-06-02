import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:tmo_institution/features/organization_permission_sets/data/models/OrganizationPermissionDetailResponse.dart';
import 'package:tmo_institution/features/organization_permission_sets/domain/repositories/organization_permission_repository.dart';
import '../../../../../core/error/failures.dart';
import '../../../../../core/usecases/usecase.dart';

class GetOrganizationPermissionDetailUsecase
    implements
        UseCase<OrganizationPermissionDetailResponse,
            OrganizationPermissionDetailParams> {
  final OrganizationPermissionRepository repository;
  GetOrganizationPermissionDetailUsecase(this.repository);

  @override
  Future<Either<Failure, OrganizationPermissionDetailResponse>> call(
      OrganizationPermissionDetailParams params) async {
    return await repository.getOrganizationPermissionDetail(params);
  }
}

class OrganizationPermissionDetailParams extends Equatable {
  final int? id;

  const OrganizationPermissionDetailParams({required this.id});

  Map<String, dynamic> toJson() => {"id": id};

  @override
  List<Object?> get props => [id];
}
