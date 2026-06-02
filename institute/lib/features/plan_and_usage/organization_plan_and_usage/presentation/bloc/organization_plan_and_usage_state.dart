import 'package:in_app_purchase/in_app_purchase.dart';
import 'package:tmo_institution/core/error/failures.dart';
import 'package:tmo_institution/features/organization_permission_sets/data/models/AdminModuleResponse.dart';
import 'package:tmo_institution/features/plan_and_usage/organization_plan_and_usage/data/models/OrganizationPlanAndUsageDataItems.dart';
import 'package:tmo_institution/features/plan_and_usage/organization_plan_and_usage/data/models/OrganizationPlanAndUsageDetailResponse.dart';
import 'package:tmo_institution/features/plan_and_usage/organization_plan_and_usage/data/models/subscription_plans_purchase/Subscription_plan_purchase_response.dart';
import 'package:tmo_institution/features/plan_and_usage/organization_plan_and_usage/data/models/subscription_plans_purchase/subscription_plan_purchase_data.dart';

import '../../data/models/data_usage/Data_usage_detail_response.dart';
import '../../data/models/organization_plan_and_usage_detail_data.dart';
import '../../data/models/user_plans/plan_usage_response.dart';
import '../../data/models/verifyPayment/verify_payment_response.dart';
import '../../domain/entites/subcription_entity.dart';



sealed class OrganizationPlanAndUsageState {}

final class OrganizationPlanAndUsageInitial
    extends OrganizationPlanAndUsageState {}

final class OrganizationPlanAndUsageLoading
    extends OrganizationPlanAndUsageState {}

final class OrganizationPlanAndUsageSuccess
    extends OrganizationPlanAndUsageState {
  final PlanUsageResponse? response;
  OrganizationPlanAndUsageSuccess(this.response);
}


final class OrganizationGetDataUsageSuccess
    extends OrganizationPlanAndUsageState {
  final DataUsageDetailResponse? response;
  OrganizationGetDataUsageSuccess(this.response);
}
final class OrganizationPlanAndUsageDetailSuccess
    extends OrganizationPlanAndUsageState {
  final List<OrganizationPlanAndUsageDetailData> response;

  OrganizationPlanAndUsageDetailSuccess(this.response);
}

final class OrganizationPlanAndUsageAdminModulesSuccess
    extends OrganizationPlanAndUsageState {
  final List<AdminModule>? response;
  OrganizationPlanAndUsageAdminModulesSuccess(this.response);
}

final class CreateOrganizationPlanAndUsageSuccess
    extends OrganizationPlanAndUsageState {
  final OrganizationPlanAndUsageDataItems createdData;
  CreateOrganizationPlanAndUsageSuccess(this.createdData);
}

final class UpadteOrganizationPlanAndUsageSuccess
    extends OrganizationPlanAndUsageState {
  final OrganizationPlanAndUsageDataItems updatedData;
  final int updateId;
  UpadteOrganizationPlanAndUsageSuccess(this.updatedData, this.updateId);
}

final class DeleteOrganizationPlanAndUsageSuccess
    extends OrganizationPlanAndUsageState {
  final int deleteId;

  DeleteOrganizationPlanAndUsageSuccess(this.deleteId);
}

final class OrganizationPlanAndUsageFail extends OrganizationPlanAndUsageState {
  final Failure failure;
  OrganizationPlanAndUsageFail(this.failure);
  @override
  List<Object> get props => [failure];
}


class VerifyPaymentStatusSuccessState extends OrganizationPlanAndUsageState {
  final VerifyPaymentResponse? verifyPaymentResponse;
  VerifyPaymentStatusSuccessState(this.verifyPaymentResponse);
}

class SubscriptionPlanPurchaseSuccess extends OrganizationPlanAndUsageState{
  final SubscriptionPlanPurchaseResponse response;
  SubscriptionPlanPurchaseSuccess(this.response);
}


class IapLoading extends OrganizationPlanAndUsageState {}

class IapLoaded extends OrganizationPlanAndUsageState {
  final List<ProductDetails> subscriptions;

  IapLoaded(this.subscriptions);
}

class IapPurchased extends OrganizationPlanAndUsageState {


}

class IapError extends OrganizationPlanAndUsageState {
  final String message;

  IapError(this.message);
}

/// Emitted when Apple App Store Server Notifications reports status 2 (Expired)
/// or the backend returns a paymentStatus of 'expired'/'inactive'.
/// The UI should show a subscription-expired screen and offer a restore option.
class SubscriptionExpiredState extends OrganizationPlanAndUsageState {
  final String message;
  SubscriptionExpiredState([this.message = 'Your subscription has expired.']);
}