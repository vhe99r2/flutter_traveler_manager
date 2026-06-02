import 'package:dartz/dartz.dart';
import 'package:tmo_institution/features/organization_dashboard/domain/repositories/organization_dashboard_repository.dart';
import 'package:tmo_institution/features/signup/data/models/user/signup_response.dart';
import '../../../../../core/error/failures.dart';
import '../../../../../core/usecases/usecase.dart';

class DeleteOrganizationDashboardListItemUsecase
    implements UseCase<SignupResponse, String> {
  final OrganizationDashboardRepository repository;
  DeleteOrganizationDashboardListItemUsecase(this.repository);

  @override
  Future<Either<Failure, SignupResponse>> call(String id) async {
    return await repository.deleteOrganizationDashboard(id);
  }
}
