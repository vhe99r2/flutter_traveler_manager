import 'package:in_app_purchase/in_app_purchase.dart';
import 'package:tmo_institution/features/plan_and_usage/organization_plan_and_usage/domain/use_cases/create_organization_plan_and_usage_usecase.dart';

import '../../domain/use_cases/verify_payment_status_usecase.dart';

sealed class OrganizationPlanAndUsageEvent {}

class OrganizationPlanAndUsageGetDataEvent
    extends OrganizationPlanAndUsageEvent {
  OrganizationPlanAndUsageGetDataEvent();
}

class OrganizationPlanAndUsageDetailGetDataEvent
    extends OrganizationPlanAndUsageEvent {
  OrganizationPlanAndUsageDetailGetDataEvent();
}


class OrganizationDataUsageDetailGetDataEvent
    extends OrganizationPlanAndUsageEvent {
  OrganizationDataUsageDetailGetDataEvent();
}
class OrganizationPlanAndUsageAdminModulesGetDataEvent
    extends OrganizationPlanAndUsageEvent {
  OrganizationPlanAndUsageAdminModulesGetDataEvent();
}

class CreateOrganizationPlanAndUsageEvent
    extends OrganizationPlanAndUsageEvent {
  final CreateOrganizationPlanAndUsageParams params;
  CreateOrganizationPlanAndUsageEvent(this.params);
}





class UpdateOrganizationPlanAndUsageEvent
    extends OrganizationPlanAndUsageEvent {
  final CreateOrganizationPlanAndUsageParams params;
  final int updateId;
  UpdateOrganizationPlanAndUsageEvent(this.params, this.updateId);
}

class DeleteOrganizationPlanAndUsageEvent
    extends OrganizationPlanAndUsageEvent {
  final int deleteId;
  DeleteOrganizationPlanAndUsageEvent(this.deleteId);
}


class LoadSubscriptions extends OrganizationPlanAndUsageEvent {
  final Set<String> productIds;

  LoadSubscriptions(this.productIds);
}

class BuySubscriptionEvent extends OrganizationPlanAndUsageEvent {
  final ProductDetails product;

  BuySubscriptionEvent(this.product);
}

class RestoreSubscriptionEvent extends OrganizationPlanAndUsageEvent {
  RestoreSubscriptionEvent();
}

class PurchaseUpdated extends OrganizationPlanAndUsageEvent {
  final PurchaseDetails purchase;

  PurchaseUpdated(this.purchase);
}

class VerifyPaymentStatusEvent extends OrganizationPlanAndUsageEvent {
  final VerifyPaymentStatusParams params;
  /// The original PurchaseDetails must be carried here so that
  /// completePurchase (transaction.finish) can be called AFTER
  /// the backend has acknowledged the receipt.
  final PurchaseDetails? purchase;
  VerifyPaymentStatusEvent(this.params, {this.purchase});
}

class SubcriptionPlanPurchaseEvent extends OrganizationPlanAndUsageEvent {
  final String params;
  SubcriptionPlanPurchaseEvent(this.params);
}