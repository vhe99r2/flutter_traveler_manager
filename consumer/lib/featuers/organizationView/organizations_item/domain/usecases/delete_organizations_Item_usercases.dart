import 'package:dartz/dartz.dart';
import 'package:tmo/core/error/failures.dart';
import 'package:tmo/core/usecases/usecase.dart';
import 'package:tmo/featuers/organizationView/organizations_item/domain/repositories/repositories.dart';
import 'package:tmo/featuers/signup/data/models/user/signup_response.dart';
import 'package:tmo/featuers/travelers_item/domain/repositories/repositories.dart';

class DeleteOrganizationsItemUsecase
    implements UseCase<SignupResponse, DeleteOrganizationsItemParams> {
  final OrganizationsItemRepository repository;
  DeleteOrganizationsItemUsecase(this.repository);

  @override
  Future<Either<Failure, SignupResponse>> call(
      DeleteOrganizationsItemParams params) {
    return repository.onDeleteOrganizationsItem(params, params.colleactionId);
  }
}

class DeleteOrganizationsItemParams {
  final int colleactionId;
  DeleteOrganizationsItemParams({required this.colleactionId});
}
