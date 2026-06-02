import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:tmo_institution/features/organization_roles/data/models/OrganizationRoleDetailResponse.dart';
import 'package:tmo_institution/features/organization_roles/domain/repositories/organization_role_repository.dart';
import '../../../../../core/error/failures.dart';
import '../../../../../core/usecases/usecase.dart';

class GetOrganizationRoleDetailUsecase
    implements
        UseCase<OrganizationRoleDetailResponse, OrganizationRoleDetailParams> {
  final OrganizationRoleRepository repository;
  GetOrganizationRoleDetailUsecase(this.repository);

  @override
  Future<Either<Failure, OrganizationRoleDetailResponse>> call(
      OrganizationRoleDetailParams params) async {
    return await repository.getOrganizationRoleDetail(params);
  }
}

class OrganizationRoleDetailParams extends Equatable {
  final int? id;

  const OrganizationRoleDetailParams({required this.id});

  Map<String, dynamic> toJson() => {"id": id};

  @override
  List<Object?> get props => [id];
}
