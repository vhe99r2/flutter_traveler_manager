
import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:tmo_institution/features/plan_and_usage/licenses/data/models/licenses_subscription_list/licenses_subscription_list_response.dart';
import '../../../../../core/error/failures.dart';
import '../../../../../core/usecases/usecase.dart';
import '../repositories/collection_plan_and_usage_licenses_repository.dart';


class GetLicensesSubscriptionListUsecase  extends UseCase<LicensesSubscriptionListResponse,GetLicensesSubscriptionListParams>{

  final PlanAndUsageLicensesRepository repository;
  GetLicensesSubscriptionListUsecase(this.repository);

  @override
  Future<Either<Failure, LicensesSubscriptionListResponse>> call(GetLicensesSubscriptionListParams params) {
  return repository.getLicensesSubscriptionList(params);
  }

}

class GetLicensesSubscriptionListParams extends Equatable {
  final String page;
  final String limit;

  const GetLicensesSubscriptionListParams({
    required this.page,
    required this.limit
  });

  Map<String, dynamic> toJson() =>
      {"page": page, "limit": limit};

  @override
  // TODO: implement props
  List<Object?> get props =>  [page, limit];
}