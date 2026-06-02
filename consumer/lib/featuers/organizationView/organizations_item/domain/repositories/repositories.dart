import 'package:dartz/dartz.dart';
import 'package:tmo/core/error/failures.dart';
import 'package:tmo/featuers/organizationView/organizations_item/data/models/organizations_user/OrganizationsItemResponse.dart';
import 'package:tmo/featuers/organizationView/organizations_item/domain/usecases/delete_organizations_Item_usercases.dart';
import 'package:tmo/featuers/organizationView/organizations_item/domain/usecases/get_connected_organizations_Item_usecases.dart';
import 'package:tmo/featuers/signup/data/models/user/signup_response.dart';

abstract class OrganizationsItemRepository {
  Future<Either<Failure, SignupResponse>> onDeleteOrganizationsItem(
      DeleteOrganizationsItemParams params, int updateId);

  Future<Either<Failure, OrganizationsItemResponse>> getOrganizationsItem(
      GetOrganizationsParam prams);
}
