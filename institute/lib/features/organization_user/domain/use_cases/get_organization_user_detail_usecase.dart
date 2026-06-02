import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:tmo_institution/features/organization_user/data/models/OrganizationUserDetailResponse.dart';
import 'package:tmo_institution/features/organization_user/domain/repositories/organization_user_repository.dart';
import '../../../../../core/error/failures.dart';
import '../../../../../core/usecases/usecase.dart';
import '../../data/models/OrganisationUserDataResponse.dart';

class GetOrganizationUserDetailUsecase
    implements
        UseCase<SingleOrganizationUserResponse, OrganizationUserDetailParams> {
  final OrganizationUserRepository repository;
  GetOrganizationUserDetailUsecase(this.repository);

  @override
  Future<Either<Failure, SingleOrganizationUserResponse>> call(
      OrganizationUserDetailParams params) async {
    return await repository.getOrganizationUserDetail(params);
  }
}

class OrganizationUserDetailParams extends Equatable {
  final int? id;

  const OrganizationUserDetailParams({required this.id});

  Map<String, dynamic> toJson() => {"id": id};

  @override
  List<Object?> get props => [id];
}
