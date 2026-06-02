part of 'traveller_dialog_bloc.dart';

@immutable
sealed class TravellerDialogEvent {}

class FetchCurrentLocationDialogEvent extends TravellerDialogEvent {}
class GetInviteTmoEmailEvent extends TravellerDialogEvent {
  final InviteTmoEmailParams inviteTmoEmailParams;

  GetInviteTmoEmailEvent(this.inviteTmoEmailParams);
}


class GeneratePaymentIntentEvent extends TravellerDialogEvent {
  final GeneratePaymentIntentParams params;
  GeneratePaymentIntentEvent(this.params);
}

class GetAvailablePurchaseOptionEvent extends TravellerDialogEvent {
  final GetAvailablePurchaseOptionParams params;
  GetAvailablePurchaseOptionEvent(this.params);
}

class GetInAppPurchaseProductsEvent extends TravellerDialogEvent {
  final Set<String> params;
  final int siteId;
  GetInAppPurchaseProductsEvent(this.params,this.siteId);
}


class BuyProductsEvent extends TravellerDialogEvent {
  final ProductDetails params;
  BuyProductsEvent(this.params);
}

class VerifyPaymentStatusEvent extends TravellerDialogEvent {
  final VerifyPaymentStatusParams params;
  VerifyPaymentStatusEvent(this.params);
}

class ProductPurchaseUpdatedEvent extends TravellerDialogEvent {
  final List<PurchaseDetails> params;
  ProductPurchaseUpdatedEvent(this.params);
}

class GetLanguageOptionEvent extends TravellerDialogEvent {
  final GetLanguageOptionParams params;
  GetLanguageOptionEvent(this.params);
}

class GetInviteTmoQrEvent extends TravellerDialogEvent {
  final InviteTmoQrParams inviteTmoQrParams;
  GetInviteTmoQrEvent(this.inviteTmoQrParams);
}

class ShareSiteEvent extends TravellerDialogEvent {
  final ShareSiteEmailParams inviteTmoQrParams;
  ShareSiteEvent(this.inviteTmoQrParams);
}

class smsNotificationShareInviteSiteEvent extends TravellerDialogEvent {
  final SmsNotificationShareInviteParam smsNotificationShareInviteParam;
  smsNotificationShareInviteSiteEvent(this.smsNotificationShareInviteParam);
}

class GetEncriptedSiteIdEvent extends TravellerDialogEvent{
  final int siteId;
  GetEncriptedSiteIdEvent(this.siteId);
}