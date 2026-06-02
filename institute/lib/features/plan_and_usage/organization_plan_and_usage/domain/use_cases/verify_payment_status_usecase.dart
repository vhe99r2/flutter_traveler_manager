import 'dart:core';

import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import '../../../../../core/error/failures.dart';
import '../../../../../core/usecases/usecase.dart';
import '../../data/models/verifyPayment/verify_payment_response.dart';
import '../repositories/organization_plan_and_usage_repository.dart';

class VerifyPaymentStatusUsecase implements UseCase<VerifyPaymentResponse, VerifyPaymentStatusParams> {

  final OrganizationPlanAndUsageRepository repository;
  VerifyPaymentStatusUsecase(this.repository);

  @override
  Future<Either<Failure, VerifyPaymentResponse>> call(VerifyPaymentStatusParams params) async {
    return await repository.verifyPaymentStatus(params);
  }
}

class VerifyPaymentStatusParams extends Equatable {
  final String? planId;
 final  String? transactionId;
 final  String? originalTransactionId;
 final  String? bundleId;
 final  String? productId;
 final num? purchaseDate;
  final    num? originalPurchaseDate;
 final num? quantity;
 final     String? type;
 final String? deviceVerification;
  final    String? deviceVerificationNonce;
  final String? inAppOwnershipType;
   final   num? signedDate;
  final String? environment;
  final   String? transactionReason;
  final String? storefront;
   final   String? storefrontId;
 final String? price;
  final  String? currency;
  final String? appTransactionId;


  const VerifyPaymentStatusParams({
    required this.planId,
    required this.transactionId,
    required this.originalTransactionId,
    required this.bundleId,
    required this.productId,
    required this.purchaseDate,
    required this.originalPurchaseDate,
    required this.quantity,
    required this.type,
    required this.deviceVerification,
    required this.deviceVerificationNonce,
    required this.inAppOwnershipType,
    required this.signedDate,
    required this.environment,
    required this.transactionReason,
    required this.storefront,
    required this.storefrontId,
    required this.price,
    required this.currency,
    required this.appTransactionId,

  });

  Map<String, dynamic> toJson() => {
    'planId': planId,
    'transactionId': transactionId,
  'originalTransactionId':originalTransactionId,
  'bundleId':bundleId,
  'productId':productId,
  'purchaseDate':purchaseDate,
  'originalPurchaseDate':originalPurchaseDate,
  'quantity' :quantity,
  'type':type,
  'deviceVerification':deviceVerification,
  'deviceVerificationNonce':deviceVerificationNonce,
  'inAppOwnershipType':inAppOwnershipType,
  'signedDate':signedDate,
  'environment':environment,
  'transactionReason':transactionReason,
  'storefront':storefront,
  'storefrontId':storefrontId,
  'price':price,
  'currency':currency,
  'appTransactionId':appTransactionId,
  };

  @override
  List<Object?> get props => [planId,transactionId,originalTransactionId,bundleId,productId,purchaseDate,originalPurchaseDate,quantity,type,deviceVerification,deviceVerificationNonce,inAppOwnershipType,signedDate,environment,transactionReason,storefront,storefrontId,price,currency,appTransactionId];
}