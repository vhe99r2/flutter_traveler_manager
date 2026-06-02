import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:tmo_institution/features/organization_user/data/models/OrganizationUserResponse.dart';
import 'package:tmo_institution/features/organization_user/domain/repositories/organization_user_repository.dart';
import '../../../../../core/error/failures.dart';
import '../../../../../core/usecases/usecase.dart';

class GetOrganizationUserUsecase
    implements
        UseCase<OrganizationUserResponse, OrganizationUserCommonListParams> {
  final OrganizationUserRepository repository;
  GetOrganizationUserUsecase(this.repository);

  @override
  Future<Either<Failure, OrganizationUserResponse>> call(
      OrganizationUserCommonListParams params) async {
    return await repository.getOrganizationUser(params);
  }
}

class OrganizationUserCommonListParams extends Equatable {
  final int page;
  final int pageSize;
  final String search;
  const OrganizationUserCommonListParams(
      {required this.page, required this.pageSize, required this.search});

  Map<String, dynamic> toJson() =>
      {"page": page, "pageSize": pageSize, "search": search};

  @override
  List<Object?> get props => [page, pageSize, search];
}
