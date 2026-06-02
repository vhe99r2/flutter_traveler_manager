import 'package:dartz/dartz.dart';
import 'package:tmo_institution/features/plan_and_usage/licenses/data/models/PlanAndUsageLicensesResponse.dart';
import 'package:tmo_institution/features/plan_and_usage/licenses/data/models/create_licenses/PlanAndUsageLicensesresponse.dart';
import 'package:tmo_institution/features/plan_and_usage/licenses/data/models/licenses_subscription_list/licenses_subscription_list_response.dart';
import 'package:tmo_institution/features/plan_and_usage/licenses/domain/use_cases/create_plan_and_usage_licenses_usecase.dart';
import 'package:tmo_institution/features/plan_and_usage/licenses/domain/use_cases/get_plan_and_usage_licenses_usecase.dart';
import '../../../../../core/error/failures.dart';
import '../../../organization_plan_and_usage/data/models/subscription_plans_purchase/Subscription_plan_purchase_response.dart';
import '../../../organization_plan_and_usage/data/models/verifyPayment/verify_payment_response.dart';
import '../use_cases/get_licenses_subscription_list_usecase.dart';
import '../use_cases/licenses_verify_payment_status_usecase.dart';

abstract class PlanAndUsageLicensesRepository {
  Future<Either<Failure, PlanAndUsageLicensesResponse>> getPlanAndUsageLicenses(
      PlanAndUsageLicensesCommonListParams params);
  Future<Either<Failure, CreatePlanAndUsageLicensesResponse>>
      createPlanAndUsageLicenses(CreatePlanAndUsageLicensesParams params);
  Future<Either<Failure, CreatePlanAndUsageLicensesResponse>>
      deletePlanAndUsageLicenses(int updateId);
  Future<Either<Failure, LicensesSubscriptionListResponse>>
  getLicensesSubscriptionList(GetLicensesSubscriptionListParams params);
  Future<Either<Failure, SubscriptionPlanPurchaseResponse>> getLicensesPaymentIntent(
      String params);
  Future<Either<Failure, VerifyPaymentResponse>> verifyPaymentStatus(
      LicensesVerifyPaymentStatusParams params);
}
