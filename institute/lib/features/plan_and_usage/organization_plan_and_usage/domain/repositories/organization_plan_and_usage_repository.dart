import 'package:dartz/dartz.dart';
import 'package:tmo_institution/features/plan_and_usage/organization_plan_and_usage/data/models/OrganizationPlanAndUsageDetailResponse.dart';
import 'package:tmo_institution/features/plan_and_usage/organization_plan_and_usage/data/models/OrganizationPlanAndUsageResponse.dart';
import 'package:tmo_institution/features/plan_and_usage/organization_plan_and_usage/data/models/data_usage/Data_usage_detail_response.dart';
import 'package:tmo_institution/features/plan_and_usage/organization_plan_and_usage/data/models/organization_plan_and_usage/Create_organization_plan_and_usage_response.dart';
import 'package:tmo_institution/features/plan_and_usage/organization_plan_and_usage/data/models/subscription_plans_purchase/Subscription_plan_purchase_response.dart';
import 'package:tmo_institution/features/plan_and_usage/organization_plan_and_usage/data/models/user_plans/plan_usage_response.dart';
import 'package:tmo_institution/features/plan_and_usage/organization_plan_and_usage/domain/use_cases/create_organization_plan_and_usage_usecase.dart';
import 'package:tmo_institution/features/plan_and_usage/organization_plan_and_usage/domain/use_cases/get_organization_plan_and_usage_detail_usecase.dart';
import '../../../../../core/error/failures.dart';
import '../../data/models/verifyPayment/verify_payment_response.dart';
import '../use_cases/verify_payment_status_usecase.dart';

abstract class OrganizationPlanAndUsageRepository {
  Future<Either<Failure, PlanUsageResponse>> getOrganizationUsagePlan();
  Future<Either<Failure, DataUsageDetailResponse>> getOrganizationDataUsage();
  Future<Either<Failure, OrganizationPlanAndUsageDetailResponse>>
      getOrganizationPlanAndUsageDetail(
          OrganizationPlanAndUsageDetailParams params);
  Future<Either<Failure, CreateOrganizationPlanAndUsageResponse>>
      createOrganizationPlanAndUsage(
          CreateOrganizationPlanAndUsageParams params);
  Future<Either<Failure, CreateOrganizationPlanAndUsageResponse>>
      updateOrganizationPlanAndUsage(
          CreateOrganizationPlanAndUsageParams params, int updateId);
  Future<Either<Failure, CreateOrganizationPlanAndUsageResponse>>
      deleteOrganizationPlanAndUsage(int updateId);
  Future<Either<Failure, VerifyPaymentResponse>> verifyPaymentStatus(
      VerifyPaymentStatusParams params);
  Future<Either<Failure, SubscriptionPlanPurchaseResponse>> subscriptionPlanPurchase(
      String params);
}
