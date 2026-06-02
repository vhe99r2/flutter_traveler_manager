import 'package:dartz/dartz.dart';
import 'package:tmo_institution/core/usecases/usecase.dart';
import 'package:tmo_institution/features/organization_permission_sets/data/models/AdminModuleResponse.dart';
import 'package:tmo_institution/features/organization_user/data/models/OrganizationUserDetailResponse.dart';
import 'package:tmo_institution/features/organization_user/data/models/OrganizationUserResponse.dart';
import 'package:tmo_institution/features/organization_user/data/models/organization_user/Create_organization_user_response.dart';
import 'package:tmo_institution/features/organization_user/domain/use_cases/create_organization_user_usecase.dart';
import 'package:tmo_institution/features/organization_user/domain/use_cases/get_organization_user_detail_usecase.dart';
import 'package:tmo_institution/features/organization_user/domain/use_cases/get_organization_user_usecase.dart';
import '../../../../../core/error/failures.dart';
import '../../data/models/OrganisationUserDataResponse.dart';
import '../../data/models/resentEmail/resent_email_response.dart';

abstract class OrganizationUserRepository {
  Future<Either<Failure, OrganizationUserResponse>> getOrganizationUser(
      OrganizationUserCommonListParams params);
  Future<Either<Failure, SingleOrganizationUserResponse>>
      getOrganizationUserDetail(OrganizationUserDetailParams params);
  Future<Either<Failure, ResentEmailResponse>>
  resentUserLoginEmail(int params);
  Future<Either<Failure, AdminModuleResponse>> getOrganizationUserAdminModules(
      NoParams params);
  Future<Either<Failure, CreateOrganizationUserResponse>>
      createOrganizationUser(CreateOrganizationUserParams params);
  Future<Either<Failure, CreateOrganizationUserResponse>>
      updateOrganizationUser(CreateOrganizationUserParams params, int updateId);
  Future<Either<Failure, CreateOrganizationUserResponse>>
      deleteOrganizationUser(int updateId);
}
