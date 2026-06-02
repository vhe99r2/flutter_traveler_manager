import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:bloc/bloc.dart';
import 'package:flutter/cupertino.dart';
import 'package:in_app_purchase/in_app_purchase.dart';
import 'package:tmo_institution/core/usecases/usecase.dart';
import 'package:tmo_institution/features/plan_and_usage/organization_plan_and_usage/data/models/OrganizationPlanAndUsageDataItems.dart';
import 'package:tmo_institution/features/plan_and_usage/organization_plan_and_usage/data/models/OrganizationPlanAndUsageDetailResponse.dart';
import 'package:tmo_institution/features/plan_and_usage/organization_plan_and_usage/domain/use_cases/create_organization_plan_and_usage_usecase.dart';
import 'package:tmo_institution/features/plan_and_usage/organization_plan_and_usage/domain/use_cases/delete_organization_plan_and_usage_usecase.dart';
import 'package:tmo_institution/features/plan_and_usage/organization_plan_and_usage/domain/use_cases/get_organization_data_usage_usecase.dart';
import 'package:tmo_institution/features/plan_and_usage/organization_plan_and_usage/domain/use_cases/get_organization_plan_and_usage_detail_usecase.dart';
import 'package:tmo_institution/features/plan_and_usage/organization_plan_and_usage/domain/use_cases/get_organization_plan_and_usage_usecase.dart';
import 'package:tmo_institution/features/plan_and_usage/organization_plan_and_usage/domain/use_cases/restore_subscription_usecase.dart';
import 'package:tmo_institution/features/plan_and_usage/organization_plan_and_usage/domain/use_cases/update_organization_plan_and_usage_usecase.dart';
import 'package:tmo_institution/features/plan_and_usage/organization_plan_and_usage/domain/use_cases/verify_payment_status_usecase.dart';
import 'package:tmo_institution/features/plan_and_usage/organization_plan_and_usage/presentation/bloc/organization_plan_and_usage_event.dart';
import 'package:tmo_institution/features/plan_and_usage/organization_plan_and_usage/presentation/bloc/organization_plan_and_usage_state.dart';

import '../../../../../core/constant/strings.dart';
import '../../../../../core/error/failures.dart';
import '../../domain/repositories/iap_repository.dart';
import '../../domain/use_cases/buy_subscription_usecase.dart';
import '../../domain/use_cases/get_products_usecase.dart';
import '../../domain/use_cases/subscription_plan_purchase_usecase.dart';

class OrganizationPlanAndUsageBloc
    extends Bloc<OrganizationPlanAndUsageEvent, OrganizationPlanAndUsageState> {
  final GetOrganizationPlanAndUsageUsecase _organizationPlanAndUsageUsecase;
  final GetOrganizationPlanAndUsageDetailUsecase
      _organizationPlanAndUsageDetailUsecase;
  final CreateOrganizationPlanAndUsageUsecase
      _createOrganizationPlanAndUsageUsecase;
  final UpdateOrganizationPlanAndUsageUsecase
      _updateOrganizationPlanAndUsageUsecase;
  final DeleteOrganizationPlanAndUsageUsecase
      _deleteOrganizationPlanAndUsageUsecase;
  final GetOrganizationDataUsageUsecase
  _getOrganizationDataUsageUsecase;
  final GetSubscriptionsUseCase getSubscriptions;
  final BuySubscriptionUseCase buySubscription;
  final IapRepository repository;
  final VerifyPaymentStatusUsecase paymentStatusUsecase;
  final SubscriptionPlanPurchaseUsecase subscriptionPlanPurchaseUsecase;
  final RestoreSubscriptionUsecase _restoreSubscriptionUsecase;
  StreamSubscription? _purchaseSub;
  int planId=0;
  String productID = "";
  String price = "";
  String currencyCode="";
  int pageSize = 10;
  String search = "";
  int totalPage = 1;
  int currentPage = 1;
  OrganizationPlanAndUsageDataItems? editObj;

  OrganizationPlanAndUsageBloc(
      this._organizationPlanAndUsageUsecase,
      this._organizationPlanAndUsageDetailUsecase,
      this._createOrganizationPlanAndUsageUsecase,
      this._updateOrganizationPlanAndUsageUsecase,
      this._deleteOrganizationPlanAndUsageUsecase,
      this._getOrganizationDataUsageUsecase,
      this.buySubscription,
      this.getSubscriptions,
      this.subscriptionPlanPurchaseUsecase,
      this.repository,
      this.paymentStatusUsecase,
      this._restoreSubscriptionUsecase
      )
      : super(OrganizationPlanAndUsageInitial()) {
    on<OrganizationPlanAndUsageGetDataEvent>((event, emit) async {
      try {
        emit(OrganizationPlanAndUsageLoading());
        final result = await _organizationPlanAndUsageUsecase(NoParams());
        result.fold(
          (failure) => emit(OrganizationPlanAndUsageFail(failure)),
          (user) {
            emit(OrganizationPlanAndUsageSuccess(user));
            // totalPage = user!.data!.meta?.totalPages ?? 0;
            // currentPage = user.data!.meta?.currentPage ?? 0;
          },
        );
      } catch (e) {
        emit(OrganizationPlanAndUsageFail(
            ExceptionFailure("Something went wrong. Please try again.")));
      }
    });
    on<RestoreSubscriptionEvent>((event, emit)async{
      print("Subscription---restore");
      await _restoreSubscriptionUsecase();
    });
   on<VerifyPaymentStatusEvent>(_onVerifyPaymentStatus);
    on<SubcriptionPlanPurchaseEvent>((event, emit)async{
      try {
        emit(OrganizationPlanAndUsageLoading());
        planId=int.tryParse(event.params)??0;
        final result = await subscriptionPlanPurchaseUsecase(event.params);
        result.fold(
              (failure) => emit(OrganizationPlanAndUsageFail(failure)),
              (user) {
            emit(SubscriptionPlanPurchaseSuccess(user));
            // totalPage = user!.data!.meta?.totalPages ?? 0;
            // currentPage = user.data!.meta?.currentPage ?? 0;
          },
        );
      } catch (e) {
        emit(OrganizationPlanAndUsageFail(
            ExceptionFailure("Something went wrong. Please try again.")));
      }
    });

    on<OrganizationPlanAndUsageDetailGetDataEvent>((event, emit) async {
      try {
        emit(OrganizationPlanAndUsageLoading());
        final result = await _organizationPlanAndUsageDetailUsecase(
            OrganizationPlanAndUsageDetailParams(id: (editObj?.id ?? 0)));
        result.fold(
          (failure) => emit(OrganizationPlanAndUsageFail(failure)),
          (user) {
            emit(OrganizationPlanAndUsageDetailSuccess(user.data));
            // totalPage = user!.data!.meta?.totalPages ?? 0;
            // currentPage = user.data!.meta?.currentPage ?? 0;
          },
        );
      } catch (e) {
        emit(OrganizationPlanAndUsageFail(
            ExceptionFailure("Something went wrong. Please try again.")));
      }
    });
    on<OrganizationDataUsageDetailGetDataEvent>((event, emit) async {
      try {
        emit(OrganizationPlanAndUsageLoading());
        final result = await _getOrganizationDataUsageUsecase(NoParams());
        result.fold(
              (failure) => emit(OrganizationPlanAndUsageFail(failure)),
              (user) {
            emit(OrganizationGetDataUsageSuccess(user));

          },
        );
      } catch (e) {
        emit(OrganizationPlanAndUsageFail(
            ExceptionFailure("Something went wrong. Please try again.")));
      }
    });
    on<CreateOrganizationPlanAndUsageEvent>(_onCreateOrganizationPlanAndUsage);
    on<UpdateOrganizationPlanAndUsageEvent>((event, emit) async {
      try {
        emit(OrganizationPlanAndUsageLoading());
        final result = await _updateOrganizationPlanAndUsageUsecase(
            UpdateOrganizationPlanAndUsageParams(
                updateId: event.updateId, updatedData: event.params));
        result.fold(
          (failure) => emit(OrganizationPlanAndUsageFail(failure)),
          (user) {
            emit(UpadteOrganizationPlanAndUsageSuccess(
                user.data!, event.updateId));
          },
        );
      } catch (e) {
        emit(OrganizationPlanAndUsageFail(
            ExceptionFailure("Something went wrong. Please try again.")));
      }
    });
    on<DeleteOrganizationPlanAndUsageEvent>((event, emit) async {
      try {
        emit(OrganizationPlanAndUsageLoading());
        final result = await _deleteOrganizationPlanAndUsageUsecase(
            DeleteOrganizationPlanAndUsageParams(deleteId: event.deleteId));
        result.fold(
          (failure) => emit(OrganizationPlanAndUsageFail(failure)),
          (user) {
            emit(DeleteOrganizationPlanAndUsageSuccess(event.deleteId));
          },
        );
      } catch (e) {
        emit(OrganizationPlanAndUsageFail(
            ExceptionFailure("Something went wrong. Please try again.")));
      }
    });
    on<LoadSubscriptions>(_onLoad);
    on<BuySubscriptionEvent>(_onBuy);
    on<PurchaseUpdated>(_onPurchaseUpdated);

    _purchaseSub = repository.purchaseStream.listen((purchases) {
      for (final purchase in purchases) {
        add(PurchaseUpdated(purchase));
      }
    });
  }

  void _onCreateOrganizationPlanAndUsage(
      CreateOrganizationPlanAndUsageEvent event,
      Emitter<OrganizationPlanAndUsageState> emit) async {
    try {
      emit(OrganizationPlanAndUsageLoading());
      final result = await _createOrganizationPlanAndUsageUsecase(event.params);
      result.fold(
        (failure) => emit(OrganizationPlanAndUsageFail(failure)),
        (user) {
          emit(CreateOrganizationPlanAndUsageSuccess(user.data!));
        },
      );
    } catch (e) {
      debugPrint(e.toString());
      emit(OrganizationPlanAndUsageFail(ExceptionFailure(unKnowErrorMessage)));
    }
  }

  Future<void> _onLoad(
      LoadSubscriptions event,
      Emitter<OrganizationPlanAndUsageState> emit,
      ) async {
    emit(OrganizationPlanAndUsageLoading());
    try {
      productID=event.productIds.first;
      final products = await getSubscriptions(event.productIds);
      print("get product---->${products.first.price}");
      price=products.first.price;
      currencyCode=products.first.currencyCode;
      //emit(IapLoaded(products));
      add(BuySubscriptionEvent(products.first));
    } catch (e) {
      print("error--->$e");
      emit(IapError('Failed to load subscriptions'));
    }
  }

  Future<void> _onBuy(
      BuySubscriptionEvent event,
      Emitter<OrganizationPlanAndUsageState> emit,
      ) async {

    print("buy---->${event.product.price}");
    price=event.product.price;
    currencyCode=  event.product.currencyCode;

    try {
      await buySubscription(event.product);
    } catch (e) {
      print("Purchase error: $e");
      emit(IapError(e.toString().contains('cancelled')
          ? 'Purchase cancelled'
          : 'Purchase failed'));
    }
  }

  Future<void> _onPurchaseUpdated(
      PurchaseUpdated event,
      Emitter<OrganizationPlanAndUsageState> emit,
      ) async {
    print("purchase.status---->${event.purchase.status}");
    if (event.purchase.status == PurchaseStatus.purchased ||
        event.purchase.status == PurchaseStatus.restored) {
      await repository.completePurchase(event.purchase);
      if(event.purchase.productID==productID){
          Map<String, dynamic> jsonMap = jsonDecode(event.purchase.verificationData.localVerificationData);
          if (Platform.isAndroid) {
            emit(OrganizationPlanAndUsageLoading());
            add(VerifyPaymentStatusEvent(VerifyPaymentStatusParams(
                transactionId: event.purchase.purchaseID,
                originalTransactionId: jsonMap['originalTransactionId'],
                originalPurchaseDate: jsonMap['originalPurchaseDate'],
                quantity: jsonMap['quantity'],
                type: jsonMap['type'],
                bundleId: jsonMap['bundleId'],
                productId: event.purchase.productID,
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
                currency: currencyCode,
                appTransactionId: jsonMap['appTransactionId'],
                purchaseDate: jsonMap['purchaseDate'], planId: planId.toString())));
          }else if (Platform.isIOS) {
            emit(OrganizationPlanAndUsageLoading());
            add(VerifyPaymentStatusEvent(VerifyPaymentStatusParams(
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
                purchaseDate: jsonMap['purchaseDate'], planId: planId.toString())));
          }

      }
      await  repository.completePurchase(event.purchase);
      //emit(IapPurchased());
    } else if (event.purchase.status == PurchaseStatus.error) {
      emit(IapError(event.purchase.error?.message ?? 'Purchase failed'));
      await  repository.completePurchase(event.purchase);
    }else if (event.purchase.status == PurchaseStatus.canceled) {
      emit(IapError('Subscription canceled'));
      await  repository.completePurchase(event.purchase);
    }
  }

  Future<void> _onVerifyPaymentStatus(
      VerifyPaymentStatusEvent event,
      Emitter<OrganizationPlanAndUsageState> emit,
      ) async {
    try {
      emit(OrganizationPlanAndUsageLoading());
      final result = await paymentStatusUsecase(event.params);
      result.fold(
            (failure) => emit(OrganizationPlanAndUsageFail(failure)),
            (position) {
          emit(VerifyPaymentStatusSuccessState(position));
        },
      );
    } catch (e) {
      debugPrint(e.toString());
      emit(OrganizationPlanAndUsageFail(ExceptionFailure(e.toString())));
    }
  }

  @override
  Future<void> close() {
    _purchaseSub?.cancel();
    return super.close();
  }
}
