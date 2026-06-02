import 'package:dartz/dartz.dart';
import 'package:tmo/core/error/failures.dart';
import 'package:tmo/featuers/organizationView/organizations_add_item/data/models/organizations_user/OrganizationsItemResponse.dart';
import 'package:tmo/featuers/organizationView/organizations_add_item/domain/usecases/delete_organizations_Item_usercases.dart';
import 'package:tmo/featuers/organizationView/organizations_add_item/domain/usecases/get_connected_organizations_Item_usecases.dart';
import 'package:tmo/featuers/signup/data/models/user/signup_response.dart';

abstract class OrganizationsAddItemRepository {
  Future<Either<Failure, SignupResponse>> onDeleteOrganizationsAddItem(
      DeleteOrganizationsAddItemParams params, int updateId);

  Future<Either<Failure, OrganizationsAddItemResponse>> getOrganizationsAddItem(
      GetOrganizationsAddParam prams);
}
