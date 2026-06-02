part of 'plan_and_usage_licenses_bloc.dart';

@immutable
sealed class PlanAndUsageLicensesEvent {}

class PlanAndUsageLicensesGetDataEvent extends PlanAndUsageLicensesEvent {
  PlanAndUsageLicensesGetDataEvent();
}

class InitializeLicensesEvent extends PlanAndUsageLicensesEvent {
  final String? activePlanId;
  final String? numberOfUsers;
  InitializeLicensesEvent(this.activePlanId,
      this.numberOfUsers,);
}


class CreatePlanAndUsageLicensesEvent extends PlanAndUsageLicensesEvent {
  final CreatePlanAndUsageLicensesParams params;
  final OrganizationUserItem? item;
  CreatePlanAndUsageLicensesEvent(this.params, this.item);
}

class UpdatePlanAndUsageLicensesEvent extends PlanAndUsageLicensesEvent {
  final CreatePlanAndUsageLicensesParams params;
  final int updateId;
  UpdatePlanAndUsageLicensesEvent(this.params, this.updateId);
}

class DeletePlanAndUsageLicensesEvent extends PlanAndUsageLicensesEvent {
  final int deleteId;
  DeletePlanAndUsageLicensesEvent(this.deleteId);
}

class GetLicensesSubscriptionListEvent extends PlanAndUsageLicensesEvent {
  final GetLicensesSubscriptionListParams params;
  GetLicensesSubscriptionListEvent(this.params);
}
class GetLicensesPaymentIntentEvent extends PlanAndUsageLicensesEvent {
  final String productid;
  GetLicensesPaymentIntentEvent(this.productid);
}


class LicensesLoadSubscriptions extends PlanAndUsageLicensesEvent {
  final Set<String> productIds;

  LicensesLoadSubscriptions(this.productIds);
}

class BuyLicensesSubscriptionEvent extends PlanAndUsageLicensesEvent {
  final ProductDetails product;

  BuyLicensesSubscriptionEvent(this.product);
}

class LicensesPurchaseUpdated extends PlanAndUsageLicensesEvent {
  final PurchaseDetails purchase;
  LicensesPurchaseUpdated(this.purchase);
}

class LicensesVerifyPaymentStatusEvent extends PlanAndUsageLicensesEvent {
  final LicensesVerifyPaymentStatusParams params;
  /// The original PurchaseDetails must be carried here so that
  /// completePurchase (transaction.finish) can be called AFTER
  /// the backend has acknowledged the receipt.
  final PurchaseDetails? purchase;
  LicensesVerifyPaymentStatusEvent(this.params, {this.purchase});
}