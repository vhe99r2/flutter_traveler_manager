import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:bloc/bloc.dart';
import 'package:flutter/cupertino.dart';
import 'package:in_app_purchase/in_app_purchase.dart';
import 'package:tmo_institution/features/organization_user/data/models/OrganizationUserResponse.dart';
import 'package:tmo_institution/features/plan_and_usage/licenses/data/models/PlanAndUsageLicensesDataItems.dart';
import 'package:tmo_institution/features/plan_and_usage/licenses/data/models/licenses_subscription_list/license_subscription_data_items.dart';
import 'package:tmo_institution/features/plan_and_usage/licenses/domain/use_cases/delete_plan_and_usage_licenses_usecase.dart';
import 'package:tmo_institution/features/plan_and_usage/licenses/domain/use_cases/get_licenses_subscription_list_usecase.dart';
import '../../../../../core/constant/strings.dart';
import '../../../../../core/error/failures.dart';
import '../../../organization_plan_and_usage/data/models/subscription_plans_purchase/Subscription_plan_purchase_response.dart';
import '../../../organization_plan_and_usage/data/models/verifyPayment/verify_payment_response.dart';
import '../../../organization_plan_and_usage/domain/repositories/iap_repository.dart';
import '../../../organization_plan_and_usage/domain/use_cases/buy_subscription_usecase.dart';
import '../../../organization_plan_and_usage/domain/use_cases/get_products_usecase.dart';
import '../../../organization_plan_and_usage/domain/use_cases/verify_payment_status_usecase.dart';
import '../../../organization_plan_and_usage/presentation/bloc/organization_plan_and_usage_event.dart';
import '../../../organization_plan_and_usage/presentation/bloc/organization_plan_and_usage_state.dart';
import '../../data/models/licenses_subscription_list/licenses_subscription_list_response.dart';
import '../../domain/use_cases/create_plan_and_usage_licenses_usecase.dart';
import '../../domain/use_cases/get_licenses_payment_intent_usecase.dart';
import '../../domain/use_cases/get_plan_and_usage_licenses_usecase.dart';
import '../../domain/use_cases/licenses_verify_payment_status_usecase.dart';

part 'plan_and_usage_licenses_event.dart';
part 'plan_and_usage_licenses_state.dart';

class PlanAndUsageLicensesBloc
    extends Bloc<PlanAndUsageLicensesEvent, PlanAndUsageLicensesState> {
  final GetPlanAndUsageLicensesUsecase _planAndUsageLicensesUsecase;
  final CreatePlanAndUsageLicensesUsecase _createPlanAndUsageLicensesUsecase;
  final DeletePlanAndUsageLicensesUsecase _deletePlanAndUsageLicensesUsecase;
  final GetLicensesSubscriptionListUsecase _getLicensesSubscriptionListUsecase;
  final GetSubscriptionsUseCase getSubscriptions;
  final BuySubscriptionUseCase buySubscription;
  final IapRepository repository;
  final LicensesVerifyPaymentStatusUsecase paymentStatusUsecase;
  final GetLicensesPaymentIntentUsecase _getLicensesPaymentIntentUsecase;
  StreamSubscription? _purchaseSub;
  String activePlanId="";
  String numberOfUsers="";
  int planId=0;
  String productID = "";
  String price = "";
  int pageSize = 10;
  String search = "";
  int totalPage = 1;
  int currentPage = 1;
  PlanAndUsageLicensesDataItems? selectedItem;

  PlanAndUsageLicensesBloc(
      this._planAndUsageLicensesUsecase,
      this._createPlanAndUsageLicensesUsecase,
      this._deletePlanAndUsageLicensesUsecase,
      this._getLicensesSubscriptionListUsecase,
      this.getSubscriptions,
      this.buySubscription,
      this.repository,
      this.paymentStatusUsecase,this._getLicensesPaymentIntentUsecase)
      : super(PlanAndUsageLicensesInitial()) {

    on<InitializeLicensesEvent>((event, emit) {
      // store values or trigger API
      activePlanId=event.activePlanId??"";
      numberOfUsers=event.numberOfUsers??"";
      print("PlanId: ${event.activePlanId}");
      print("Users: ${event.numberOfUsers}");
    });
    on<PlanAndUsageLicensesGetDataEvent>((event, emit) async {
      try {
        emit(PlanAndUsageLicensesLoading());
        final result = await _planAndUsageLicensesUsecase(
            PlanAndUsageLicensesCommonListParams(
                pageSize: pageSize, page: currentPage, search: search));
        result.fold(
          (failure) => emit(PlanAndUsageLicensesFail(failure)),
          (user) {
            emit(PlanAndUsageLicensesSuccess(user.data));
          },
        );
      } catch (e) {
        emit(PlanAndUsageLicensesFail(
            ExceptionFailure("Something went wrong. Please try again.")));
      }
    });
    on<CreatePlanAndUsageLicensesEvent>(_onCreatePlanAndUsageLicenses);
    on<GetLicensesSubscriptionListEvent>(_onGetLicensesSubscriptionList);
    on<GetLicensesPaymentIntentEvent>(_onLicensePaymentIntent);
    on<LicensesLoadSubscriptions>(_onLoad);
    on<BuyLicensesSubscriptionEvent>(_onBuy);
    on<LicensesPurchaseUpdated>(_onPurchaseUpdated);
    on<LicensesVerifyPaymentStatusEvent>(_onVerifyPaymentStatus);

    _purchaseSub = repository.purchaseStream.listen((purchases) {
      for (final purchase in purchases) {
        add(LicensesPurchaseUpdated(purchase));
      }
    });
    on<DeletePlanAndUsageLicensesEvent>((event, emit) async {
      try {
        emit(PlanAndUsageLicensesLoading());
        final result = await _deletePlanAndUsageLicensesUsecase(
            DeletePlanAndUsageLicensesParams(deleteId: event.deleteId));
        result.fold(
          (failure) => emit(PlanAndUsageLicensesFail(failure)),
          (user) {
            emit(DeletePlanAndUsageLicensesSuccess(event.deleteId));
          },
        );
      } catch (e) {
        emit(PlanAndUsageLicensesFail(
            ExceptionFailure("Something went wrong. Please try again.")));
      }
    });
  }

  void _onCreatePlanAndUsageLicenses(CreatePlanAndUsageLicensesEvent event,
      Emitter<PlanAndUsageLicensesState> emit) async {
    try {
      emit(PlanAndUsageLicensesLoading());
      final result = await _createPlanAndUsageLicensesUsecase(event.params);
      result.fold(
        (failure) => emit(PlanAndUsageLicensesFail(failure)),
        (user) {
          emit(CreatePlanAndUsageLicensesSuccess(event.item));
        },
      );
    } catch (e) {
      debugPrint(e.toString());
      emit(PlanAndUsageLicensesFail(ExceptionFailure(unKnowErrorMessage)));
    }
  }

  void _onGetLicensesSubscriptionList(GetLicensesSubscriptionListEvent event,
      Emitter<PlanAndUsageLicensesState> emit) async {
    try {
      emit(PlanAndUsageLicensesLoading());
      final result = await _getLicensesSubscriptionListUsecase(event.params);
      result.fold(
            (failure) => emit(PlanAndUsageLicensesFail(failure)),
            (user) {
          emit(GetLicensesSubscriptionListSuccess(user));
        },
      );
    } catch (e) {
      debugPrint(e.toString());
      emit(PlanAndUsageLicensesFail(ExceptionFailure(unKnowErrorMessage)));
    }
  }


  void _onLicensePaymentIntent(GetLicensesPaymentIntentEvent event,
  Emitter<PlanAndUsageLicensesState> emit) async {
  try {
  emit(PlanAndUsageLicensesLoading());
  print("Prodcut---> test ${event.productid}");
  final result = await _getLicensesPaymentIntentUsecase(event.productid);
  result.fold(
  (failure) => emit(PlanAndUsageLicensesFail(failure)),
  (user) {
  emit(GetLicensesPaymentIntentSuccess(user));
  },
  );
  } catch (e) {
  debugPrint(e.toString());
  emit(PlanAndUsageLicensesFail(ExceptionFailure(unKnowErrorMessage)));
  }

  }


  Future<void> _onLoad(
      LicensesLoadSubscriptions event,
      Emitter<PlanAndUsageLicensesState> emit,
      ) async {
    emit(PlanAndUsageLicensesLoading());
    try {
      productID=event.productIds.first;
      final products = await getSubscriptions(event.productIds);
      print("get product---->${products.first.price}");
      price=products.first.price;
     emit(LicensesIapError(""));
      add(BuyLicensesSubscriptionEvent(products.first));
    } catch (e) {
      print("error--->$e");
      emit(LicensesIapError('Failed to load subscriptions'));
    }
  }

  Future<void> _onBuy(
      BuyLicensesSubscriptionEvent event,
      Emitter<PlanAndUsageLicensesState> emit,
      ) async {

    print("buy---->${event.product.price}");
    price=event.product.price;

    await buySubscription(event.product);
  }

  Future<void> _onPurchaseUpdated(
      LicensesPurchaseUpdated event,
      Emitter<PlanAndUsageLicensesState> emit,
      ) async {
    print("purchase.status---->${event.purchase.status}");
    if (event.purchase.status == PurchaseStatus.purchased ||
        event.purchase.status == PurchaseStatus.restored) {
      await repository.completePurchase(event.purchase);
      if(event.purchase.productID==productID){
        Map<String, dynamic> jsonMap = jsonDecode(event.purchase.verificationData.localVerificationData);
        if (Platform.isAndroid) {
          emit(PlanAndUsageLicensesLoading());
          add(LicensesVerifyPaymentStatusEvent(LicensesVerifyPaymentStatusParams(
              transactionId: jsonMap['transactionId'],
              originalTransactionId: jsonMap['originalTransactionId'],
              originalPurchaseDate: jsonMap['originalPurchaseDate'],
              quantity: jsonMap['quantity'],
              type: jsonMap['type'],
              bundleId: jsonMap['bundleId'],
              productId: jsonMap['productId'],
              deviceVerification: event.purchase.verificationData
                  .serverVerificationData,
              deviceVerificationNonce: jsonMap['deviceVerificationNonce'],
              inAppOwnershipType: jsonMap['inAppOwnershipType'],
              signedDate: jsonMap['signedDate'],
              environment: jsonMap['environment'],
              transactionReason: jsonMap['transactionReason'],
              storefront: jsonMap['storefront'],
              storefrontId: jsonMap['storefrontId'],
              price: price,
              currency: jsonMap['currency'],
              appTransactionId: jsonMap['appTransactionId'],
              purchaseDate: jsonMap['purchaseDate'], licenseId: productID)));
        }else if (Platform.isIOS) {
          emit(PlanAndUsageLicensesLoading());
          add(LicensesVerifyPaymentStatusEvent(LicensesVerifyPaymentStatusParams(
              transactionId: jsonMap['transactionId'],
              originalTransactionId: jsonMap['originalTransactionId'],
              originalPurchaseDate: jsonMap['originalPurchaseDate'],
              quantity: jsonMap['quantity'],
              type: jsonMap['type'],
              bundleId: jsonMap['bundleId'],
              productId: jsonMap['productId'],
              deviceVerification: event.purchase.verificationData
                  .serverVerificationData,
              deviceVerificationNonce: jsonMap['deviceVerificationNonce'],
              inAppOwnershipType: jsonMap['inAppOwnershipType'],
              signedDate: jsonMap['signedDate'],
              environment: jsonMap['environment'],
              transactionReason: jsonMap['transactionReason'],
              storefront: jsonMap['storefront'],
              storefrontId: jsonMap['storefrontId'],
              price: price,
              currency: jsonMap['currency'],
              appTransactionId: jsonMap['appTransactionId'],
              purchaseDate: jsonMap['purchaseDate'], licenseId: productID)));
        }

      }

      await  repository.completePurchase(event.purchase);
      //emit(IapPurchased());
    } else if (event.purchase.status == PurchaseStatus.error) {
      emit(LicensesIapError(event.purchase.error?.message ?? 'Purchase failed'));
    await  repository.completePurchase(event.purchase);
    } else if (event.purchase.status == PurchaseStatus.canceled) {
      emit(LicensesIapError(event.purchase.error?.message ?? 'Purchase failed'));
      await  repository.completePurchase(event.purchase);
    }
  }

  Future<void> _onVerifyPaymentStatus(
      LicensesVerifyPaymentStatusEvent event,
      Emitter<PlanAndUsageLicensesState> emit,
      ) async {
    try {
      emit(PlanAndUsageLicensesLoading());
      final result = await paymentStatusUsecase(event.params);
      result.fold(
            (failure) => emit(PlanAndUsageLicensesFail(failure)),
            (position) {
          emit(LicensesVerifyPaymentStatusSuccessState(position));
        },
      );
    } catch (e) {
      debugPrint(e.toString());
      emit(PlanAndUsageLicensesFail(ExceptionFailure(e.toString())));
    }
  }

  @override
  Future<void> close() {
    _purchaseSub?.cancel();
    return super.close();
  }

}
