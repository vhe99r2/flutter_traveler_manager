part of 'plan_and_usage_licenses_bloc.dart';

@immutable
sealed class PlanAndUsageLicensesState {}

final class PlanAndUsageLicensesInitial extends PlanAndUsageLicensesState {}

final class PlanAndUsageLicensesLoading extends PlanAndUsageLicensesState {}

final class PlanAndUsageLicensesSuccess extends PlanAndUsageLicensesState {
  final List<PlanAndUsageLicensesDataItems> response;
  PlanAndUsageLicensesSuccess(this.response);
}


final class GetLicensesSubscriptionListSuccess extends PlanAndUsageLicensesState {
  final LicensesSubscriptionListResponse response;
  GetLicensesSubscriptionListSuccess(this.response);
}
final class CreatePlanAndUsageLicensesSuccess
    extends PlanAndUsageLicensesState {
  // final PlanAndUsageLicensesDataItems createdData;
  OrganizationUserItem? item;

  CreatePlanAndUsageLicensesSuccess(this.item);
}

final class UpadtePlanAndUsageLicensesSuccess
    extends PlanAndUsageLicensesState {
  final PlanAndUsageLicensesDataItems updatedData;
  final int updateId;
  UpadtePlanAndUsageLicensesSuccess(this.updatedData, this.updateId);
}


class GetLicensesPaymentIntentSuccess extends PlanAndUsageLicensesState{
  final SubscriptionPlanPurchaseResponse response;
  GetLicensesPaymentIntentSuccess(this.response);
}

class LicensesVerifyPaymentStatusSuccessState extends PlanAndUsageLicensesState {
  final VerifyPaymentResponse? verifyPaymentResponse;
  LicensesVerifyPaymentStatusSuccessState(this.verifyPaymentResponse);
}

final class DeletePlanAndUsageLicensesSuccess
    extends PlanAndUsageLicensesState {
  final int deleteId;

  DeletePlanAndUsageLicensesSuccess(this.deleteId);
}

final class PlanAndUsageLicensesFail extends PlanAndUsageLicensesState {
  final Failure failure;
  PlanAndUsageLicensesFail(this.failure);
  @override
  List<Object> get props => [failure];
}

class LicensesIapError extends PlanAndUsageLicensesState {
  final String message;

  LicensesIapError(this.message);
}

/// Emitted when Apple App Store Server Notifications reports status 2 (Expired)
/// or the backend returns a paymentStatus of 'expired'/'inactive'.
/// The UI should show a subscription-expired screen and offer a restore option.
class LicensesSubscriptionExpiredState extends PlanAndUsageLicensesState {
  final String message;
  LicensesSubscriptionExpiredState([this.message = 'Your subscription has expired.']);
}