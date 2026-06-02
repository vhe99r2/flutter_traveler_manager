import 'dart:core';

import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:tmo_institution/features/plan_and_usage/organization_plan_and_usage/data/models/subscription_plans_purchase/Subscription_plan_purchase_response.dart';
import '../../../../../core/error/failures.dart';
import '../../../../../core/usecases/usecase.dart';
import '../repositories/collection_plan_and_usage_licenses_repository.dart';


class GetLicensesPaymentIntentUsecase implements UseCase<SubscriptionPlanPurchaseResponse, String> {

  final PlanAndUsageLicensesRepository repository;
  GetLicensesPaymentIntentUsecase(this.repository);

  @override
  Future<Either<Failure, SubscriptionPlanPurchaseResponse>> call(String params) async {
    return await repository.getLicensesPaymentIntent(params);
  }
}
