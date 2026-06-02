import 'dart:async';
import 'dart:convert';
import 'dart:core';
import 'dart:io';

import 'package:bloc/bloc.dart';
import 'package:flutter/cupertino.dart';
import 'package:geolocator/geolocator.dart';
import 'package:in_app_purchase/in_app_purchase.dart';
import 'package:meta/meta.dart';
import 'package:tmo/featuers/explore/data/models/available_purchage_options/GetAvailblePurchaseOptionsResponse.dart';
import 'package:tmo/featuers/explore/data/models/language_option/language_options_response.dart';
import 'package:tmo/featuers/explore/data/models/site_encription/site_encription_response.dart';
import 'package:tmo/featuers/explore/data/models/verifyPayment/verify_payment_response.dart';
import 'package:tmo/featuers/explore/domain/use_cases/buy_products.dart';
import 'package:tmo/featuers/explore/domain/use_cases/get_available_purchase_option_use_case.dart';
import 'package:tmo/featuers/explore/domain/use_cases/get_complete_purchase.dart';
import 'package:tmo/featuers/explore/domain/use_cases/get_in_app_purchase_products.dart';
import 'package:tmo/featuers/explore/domain/use_cases/listen_purchase_updates.dart';
import 'package:tmo/featuers/explore/domain/use_cases/share_site_enmail_use_case.dart';
import 'package:tmo/featuers/explore/domain/use_cases/sms_notification_share_invite_use_case.dart';
import 'package:tmo/featuers/explore/domain/use_cases/verify_payment_status_usecase.dart';
import '../../../../../core/error/failures.dart';
import '../../../../signup/data/models/user/signup_response.dart';
import '../../../data/models/invite_site_contact/Invite_site_contact_response.dart';
import '../../../data/models/invite_tmo_qr/invite_tmo_site_qr_reponse.dart';
import '../../../data/models/payment_models/Generate_payment_intent_response.dart';
import '../../../domain/use_cases/generate_payment_intent_use_case.dart';
import '../../../domain/use_cases/get_current_location_use_case.dart';
import '../../../domain/use_cases/get_encripted_site_id_use_case.dart';
import '../../../domain/use_cases/get_invite_enmail_use_case.dart';
import '../../../domain/use_cases/get_invite_qr_use_case.dart';
import '../../../domain/use_cases/get_language_option_use_case.dart';

part 'traveller_dialog_event.dart';
part 'traveller_dialog_state.dart';

class TravellerDialogBloc
    extends Bloc<TravellerDialogEvent, TravellerDialogState> {
  final GetInviteTmoQrUseCase _getInviteTmoQrUseCase;
  final GetInviteTmoEmailUseCase _getInviteTmoEmailUseCase;
  final GeneratePaymentIntentUseCase _paymentIntentUseCase;
  final GetCurrentLocationUseCase _getCurrentLocationUseCase;
  final GetAvailablePurchaseOptionUseCase _availablePurchaseOptionUseCase;
  final GetLanguageOptionUseCase _getLanguageOptionUseCase;
  final GetInAppPurchaseProducts _appPurchaseProducts;
  final BuyProducts _buyProducts;
  final ListenPurchaseUpdates _listenPurchaseUpdates;
  final VerifyPaymentStatusUsecase _verifyPaymentStatusUsecase;
  final GetCompletePurchase _completePurchase;
  final ShareSiteEnmailUseCase _shareSiteEnmailUseCase;
  final SmsNotificationShareInviteUseCase _smsNotificationShareInviteSiteUseCase;
  final GetEncriptedSiteIdUseCase _getEncriptedSiteIdUseCase;
  late final StreamSubscription _sub;
  String productID = "";
  int siteId = 0;

  TravellerDialogBloc(
      this._getCurrentLocationUseCase,
      this._getInviteTmoQrUseCase,
      this._paymentIntentUseCase,
      this._getInviteTmoEmailUseCase,
      this._availablePurchaseOptionUseCase,
      this._getLanguageOptionUseCase,
      this._appPurchaseProducts,
      this._buyProducts,
      this._listenPurchaseUpdates,
      this._verifyPaymentStatusUsecase,
      this._completePurchase,
      this._shareSiteEnmailUseCase,
      this._smsNotificationShareInviteSiteUseCase,
      this._getEncriptedSiteIdUseCase,
      )
      : super(TravellerDialogInitial()) {

    _sub = _listenPurchaseUpdates().listen((purchases) {
      add(ProductPurchaseUpdatedEvent(purchases));
    });
    on<TravellerDialogEvent>((event, emit) {
      // TODO: implement event handler
    });

    on<ProductPurchaseUpdatedEvent>(_onProductPurchaseUpdated);
    on<FetchCurrentLocationDialogEvent>(_onGetCurrentLocation);
    on<GetInviteTmoQrEvent>(_onGetInviteTmoQr);
    on<GetInviteTmoEmailEvent>(_onGetInviteTmoEmail);
    on<GeneratePaymentIntentEvent>(_onGeneratePaymentIntent);
    on<GetAvailablePurchaseOptionEvent>(_onGetAvailablePurchaseOption);
    on<GetLanguageOptionEvent>(_onGetLanguageOption);
    on<BuyProductsEvent>(_onBuyProducts);
    on<GetInAppPurchaseProductsEvent>(_onGetInAppPurchaseProducts);
    on<VerifyPaymentStatusEvent>(_onVerifyPaymentStatus);
    on<ShareSiteEvent>(_onShareSiteTmoEmail);
    on<smsNotificationShareInviteSiteEvent>(_onSmsNotificationShareInviteSite);
    on<GetEncriptedSiteIdEvent>(_onGetEncriptedSiteId);

  }

  Future<void> _onProductPurchaseUpdated(
      ProductPurchaseUpdatedEvent event,
      Emitter<TravellerDialogState> emit,
      ) async {
     print("purchase data--- >${event.params.last.verificationData.localVerificationData}");
     print("purchase data purchaseId--- >${event.params.last.purchaseID}");

    PurchaseDetails purchaseDetails=event.params.first;

    if(productID==purchaseDetails.productID){
      Map<String, dynamic> jsonMap = jsonDecode(purchaseDetails.verificationData.localVerificationData);


      if (Platform.isAndroid) {
        _completePurchase(purchaseDetails);
        emit(LoadingDialogState());
        add(VerifyPaymentStatusEvent(VerifyPaymentStatusParams(siteId: siteId,
            transactionId: jsonMap['transactionId'],
            originalTransactionId: jsonMap['originalTransactionId'],
            originalPurchaseDate: jsonMap['originalPurchaseDate'],
            quantity: jsonMap['quantity'],
            type: jsonMap['type'],
            bundleId: jsonMap['bundleId'],
            productId: jsonMap['productId'],
            deviceVerification: purchaseDetails.verificationData
                .serverVerificationData,
            deviceVerificationNonce: jsonMap['deviceVerificationNonce'],
            inAppOwnershipType: jsonMap['inAppOwnershipType'],
            signedDate: jsonMap['signedDate'],
            environment: jsonMap['environment'],
            transactionReason: jsonMap['transactionReason'],
            storefront: jsonMap['storefront'],
            storefrontId: jsonMap['storefrontId'],
            price: jsonMap['price'],
            currency: jsonMap['currency'],
            appTransactionId: jsonMap['appTransactionId'],
            purchaseDate: jsonMap['purchaseDate'])));
      }else if (Platform.isIOS) {
        emit(LoadingDialogState());
        _completePurchase(purchaseDetails);
        add(VerifyPaymentStatusEvent(VerifyPaymentStatusParams(siteId: siteId,
            transactionId: jsonMap['transactionId'],
            originalTransactionId: jsonMap['originalTransactionId'],
            originalPurchaseDate: jsonMap['originalPurchaseDate'],
            quantity: jsonMap['quantity'],
            type: jsonMap['type'],
            bundleId: jsonMap['bundleId'],
            productId: jsonMap['productId'],
            deviceVerification: purchaseDetails.verificationData
                .serverVerificationData,
            deviceVerificationNonce: jsonMap['deviceVerificationNonce'],
            inAppOwnershipType: jsonMap['inAppOwnershipType'],
            signedDate: jsonMap['signedDate'],
            environment: jsonMap['environment'],
            transactionReason: jsonMap['transactionReason'],
            storefront: jsonMap['storefront'],
            storefrontId: jsonMap['storefrontId'],
            price: jsonMap['price'],
            currency: jsonMap['currency'],
            appTransactionId: jsonMap['appTransactionId'],
            purchaseDate: jsonMap['purchaseDate'])));
      }
    }

  }
  Future<void> _onBuyProducts(
      BuyProductsEvent event,
      Emitter<TravellerDialogState> emit,
      ) async {
    await _buyProducts(event.params);
  }
  Future<void> _onGetInAppPurchaseProducts(
      GetInAppPurchaseProductsEvent event,
      Emitter<TravellerDialogState> emit,
      ) async {
    try {
      emit(LoadingDialogState());
      siteId=event.siteId;
      productID=event.params.first;
      final result = await _appPurchaseProducts(event.params);
      result.fold(
            (failure) {
              print("Product--->${failure.props.first}");
              emit(DataFetchDialogFail(failure));},
            (position) {
           print("Product--->${position.last.description}");
          add(BuyProductsEvent(position.last));
          emit(GetInAppPurchaseProductsSucessState());
        },
      );
    } catch (e) {
      debugPrint(e.toString());
      emit(DataFetchDialogFail(ExceptionFailure(e.toString())));
    }
  }


  Future<void> _onVerifyPaymentStatus(
      VerifyPaymentStatusEvent event,
      Emitter<TravellerDialogState> emit,
      ) async {
    try {
      emit(LoadingDialogState());
      final result = await _verifyPaymentStatusUsecase(event.params);
      result.fold(
            (failure) => emit(DataFetchDialogFail(failure)),
            (position) {
          emit(VerifyPaymentStatusSuccessState(position));
        },
      );
    } catch (e) {
      debugPrint(e.toString());
      emit(DataFetchDialogFail(ExceptionFailure(e.toString())));
    }
  }
  void _onGetCurrentLocation(FetchCurrentLocationDialogEvent event,
      Emitter<TravellerDialogState> emit) async {
    try {
         emit(LoadingDialogState());
      final result = await _getCurrentLocationUseCase();
      result.fold(
        (failure) => emit(DataFetchDialogFail(failure)),
        (position) {
          emit(FetchCurrentLocationDialogState(position));
        },
      );
    } catch (e) {
      debugPrint(e.toString());
      emit(DataFetchDialogFail(ExceptionFailure(e.toString())));
    }
  }

  void _onGetInviteTmoQr(
      GetInviteTmoQrEvent event, Emitter<TravellerDialogState> emit) async {
    try {
      emit(LoadingDialogState());
      final result = await _getInviteTmoQrUseCase(event.inviteTmoQrParams);
      result.fold(
        (failure) => emit(DataFetchDialogFail(failure)),
        (locationData) {
          emit(GetInviteTmoQrState(locationData));
        },
      );
    } catch (e) {
      debugPrint(e.toString());
      emit(DataFetchDialogFail(ExceptionFailure(e.toString())));
    }
  }

  void _onGetInviteTmoEmail(
      GetInviteTmoEmailEvent event, Emitter<TravellerDialogState> emit) async {
    try {
      emit(LoadingDialogState());
      final result = await _getInviteTmoEmailUseCase(event.inviteTmoEmailParams);
      result.fold(
        (failure) => emit(DataFetchDialogFail(failure)),
        (locationData) {
          emit(GetInviteTmoEmailState(locationData));
        },
      );
    } catch (e) {
      debugPrint(e.toString());
      emit(DataFetchDialogFail(ExceptionFailure(e.toString())));
    }
  }

  void _onShareSiteTmoEmail(
      ShareSiteEvent event, Emitter<TravellerDialogState> emit) async {
    try {
      emit(LoadingDialogState());
      final result = await _shareSiteEnmailUseCase(event.inviteTmoQrParams);
      result.fold(
            (failure) => emit(DataFetchDialogFail(failure)),
            (locationData) {
          emit(ShareSiteSuccessState(locationData));
        },
      );
    } catch (e) {
      debugPrint(e.toString());
      emit(DataFetchDialogFail(ExceptionFailure(e.toString())));
    }
  }


  void _onSmsNotificationShareInviteSite(smsNotificationShareInviteSiteEvent event, Emitter<TravellerDialogState> emit)async{
    try {
    //  emit(LoadingDialogState());
      final result = await _smsNotificationShareInviteSiteUseCase(event.smsNotificationShareInviteParam);
      result.fold(
            (failure) => emit(DataFetchDialogFail(failure)),
            (locationData) {
          emit(SmsNotificationSuccessState(locationData));
        },
      );
    } catch (e) {
      debugPrint(e.toString());
      emit(DataFetchDialogFail(ExceptionFailure(e.toString())));
    }
  }

  void _onGeneratePaymentIntent(GeneratePaymentIntentEvent event,
      Emitter<TravellerDialogState> emit) async {
    try {
      emit(LoadingDialogState());
      final result = await _paymentIntentUseCase(event.params);
      result.fold(
        (failure) => emit(DataFetchDialogFail(failure)),
        (locationData) {
          emit(GeneratePaymentIntentState(locationData));
        },
      );
    } catch (e) {
      debugPrint(e.toString());
      emit(DataFetchDialogFail(ExceptionFailure(e.toString())));
    }
  }

  void _onGetAvailablePurchaseOption(GetAvailablePurchaseOptionEvent event,
      Emitter<TravellerDialogState> emit) async {
    try {
      emit(LoadingDialogState());
      final result = await _availablePurchaseOptionUseCase(event.params);
      result.fold(
            (failure) => emit(DataFetchDialogFail(failure)),
            (locationData) {
          emit(GetAvailablePurchaseOptionsState(locationData));
        },
      );
    } catch (e) {
      debugPrint(e.toString());
      emit(DataFetchDialogFail(ExceptionFailure(e.toString())));
    }
  }

  void _onGetLanguageOption(GetLanguageOptionEvent event,
      Emitter<TravellerDialogState> emit) async {
    try {
      emit(LoadingDialogState());
      final result = await _getLanguageOptionUseCase(event.params);
      result.fold(
            (failure) => emit(DataFetchDialogFail(failure)),
            (locationData) {
          emit(GetLanguageOptionsState(locationData));
        },
      );
    } catch (e) {
      debugPrint(e.toString());
      emit(DataFetchDialogFail(ExceptionFailure(e.toString())));
    }
  }


  void _onGetEncriptedSiteId(GetEncriptedSiteIdEvent event,
      Emitter<TravellerDialogState> emit) async {
    try {
      emit(LoadingDialogState());
      final result = await _getEncriptedSiteIdUseCase(event.siteId);
      result.fold(
            (failure) => emit(DataFetchDialogFail(failure)),
            (locationData) {
          emit(GetEncriptedSiteIdSuccessState(locationData));
        },
      );
    } catch (e) {
      debugPrint(e.toString());
      emit(DataFetchDialogFail(ExceptionFailure(e.toString())));
    }
  }

  @override
  Future<void> close() {
    _sub.cancel();
    return super.close();
  }
}
