part of 'traveller_dialog_bloc.dart';

@immutable
sealed class TravellerDialogState {}

final class TravellerDialogInitial extends TravellerDialogState {}

class LoadingDialogState extends TravellerDialogState {
  @override
  List<Object> get props => [];
}

class FetchCurrentLocationDialogState extends TravellerDialogState {
  final Position currentPosition;
  FetchCurrentLocationDialogState(this.currentPosition);
  @override
  List<Object> get props => [currentPosition];
}

class GetInviteTmoEmailState extends TravellerDialogState {
  final InviteSiteContactResponse? inviteTmoEmailParams;
  GetInviteTmoEmailState(this.inviteTmoEmailParams);
}

class GetInviteTmoQrState extends TravellerDialogState {
  final InviteTmoSiteQrResponse? inviteTmoQrParams;

  GetInviteTmoQrState(this.inviteTmoQrParams);
}


class GeneratePaymentIntentState extends TravellerDialogState {
  final GeneratePaymentIntentResponse? generatePaymentIntentResponse;
  GeneratePaymentIntentState(this.generatePaymentIntentResponse);
}


class GetInAppPurchaseProductsSucessState extends TravellerDialogState {

}

class ShareSiteSuccessState extends TravellerDialogState {
final SignupResponse response;
ShareSiteSuccessState(this.response);
}

class GetEncriptedSiteIdSuccessState extends TravellerDialogState {
final EncriptedSiteIdResponse response;
GetEncriptedSiteIdSuccessState(this.response);
}

class SmsNotificationSuccessState extends TravellerDialogState {
  final SignupResponse response;
  SmsNotificationSuccessState(this.response);
}

class VerifyPaymentStatusSuccessState extends TravellerDialogState {
  final VerifyPaymentResponse? verifyPaymentResponse;
  VerifyPaymentStatusSuccessState(this.verifyPaymentResponse);
}

class GetAvailablePurchaseOptionsState extends TravellerDialogState {
  final GetAvailblePurchaseOptionsResponse? generatePaymentIntentResponse;
  GetAvailablePurchaseOptionsState(this.generatePaymentIntentResponse);
}

class GetLanguageOptionsState extends TravellerDialogState {
  final LanguageOptionsResponse? languageOptionsResponse;
  GetLanguageOptionsState(this.languageOptionsResponse);
}

class DataFetchDialogFail extends TravellerDialogState {
  final Failure failure;
  DataFetchDialogFail(this.failure);
  @override
  List<Object> get props => [failure];
}