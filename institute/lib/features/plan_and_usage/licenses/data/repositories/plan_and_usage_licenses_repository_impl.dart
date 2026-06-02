import 'package:dartz/dartz.dart';
import 'package:tmo_institution/features/plan_and_usage/licenses/data/models/PlanAndUsageLicensesResponse.dart';
import 'package:tmo_institution/features/plan_and_usage/licenses/data/models/create_licenses/PlanAndUsageLicensesresponse.dart';
import 'package:tmo_institution/features/plan_and_usage/licenses/data/models/licenses_subscription_list/licenses_subscription_list_response.dart';
import 'package:tmo_institution/features/plan_and_usage/licenses/domain/repositories/collection_plan_and_usage_licenses_repository.dart';
import 'package:tmo_institution/features/plan_and_usage/licenses/domain/use_cases/create_plan_and_usage_licenses_usecase.dart';
import 'package:tmo_institution/features/plan_and_usage/licenses/domain/use_cases/get_plan_and_usage_licenses_usecase.dart';
import 'package:tmo_institution/features/plan_and_usage/licenses/domain/use_cases/licenses_verify_payment_status_usecase.dart';
import 'package:tmo_institution/features/plan_and_usage/organization_plan_and_usage/data/models/subscription_plans_purchase/Subscription_plan_purchase_response.dart';
import 'package:tmo_institution/features/plan_and_usage/organization_plan_and_usage/data/models/verifyPayment/verify_payment_response.dart';
import '../../../../../core/constant/strings.dart';
import '../../../../../core/error/failures.dart';
import '../../../../../core/network/network_info.dart';
import '../../domain/use_cases/get_licenses_subscription_list_usecase.dart';
import '../data_sources/remote/plan_and_usage_licenses_remote_data_source.dart';

typedef _DataSourceChooser = Future<PlanAndUsageLicensesResponse> Function();
typedef _CreatePlanAndUsageLicensesDataSourceChooser
    = Future<CreatePlanAndUsageLicensesResponse> Function();
typedef _getLicensesSubscriptionListDataSourceChooser
= Future<LicensesSubscriptionListResponse> Function();

class PlanAndUsageLicensesRepositoryImpl
    implements PlanAndUsageLicensesRepository {
  final PlanAndUsageLicensesRemoteDataSource remoteDataSource;
  final NetworkInfo networkInfo;

  PlanAndUsageLicensesRepositoryImpl({
    required this.remoteDataSource,
    required this.networkInfo,
  });

  Future<Either<Failure, PlanAndUsageLicensesResponse>> _authenticate(
    _DataSourceChooser getDataSource,
  ) async {
    if (await networkInfo.isConnected) {
      try {
        final remoteResponse = await getDataSource();
        return Right(remoteResponse);
      } on Failure catch (failure) {
        return Left(failure);
      }
    } else {
      return Left(NetworkFailure(
          "No internet connection. Please check your Wi-Fi or network and try again."));
    }
  }

  @override
  Future<Either<Failure, PlanAndUsageLicensesResponse>> getPlanAndUsageLicenses(
      PlanAndUsageLicensesCommonListParams params) async {
    if (await networkInfo.isConnected) {
      return await _authenticate(() {
        return remoteDataSource.getPlanAndUsageLicensesList(params);
      });
    } else {
     
      return Left(NetworkFailure(networkErrorMessage));
    }
  }

  @override
  Future<Either<Failure, CreatePlanAndUsageLicensesResponse>>
      createPlanAndUsageLicenses(
          CreatePlanAndUsageLicensesParams params) async {
    if (await networkInfo.isConnected) {
      return await _createPlanAndUsageLicenses(() {
        return remoteDataSource.creatPlanAndUsageLicensesList(params);
      });
    } else {
     
      return Left(NetworkFailure(networkErrorMessage));
    }
  }

  Future<Either<Failure, CreatePlanAndUsageLicensesResponse>>
      _createPlanAndUsageLicenses(
    _CreatePlanAndUsageLicensesDataSourceChooser getDataSource,
  ) async {
    if (await networkInfo.isConnected) {
      try {
        final remoteResponse = await getDataSource();
        return Right(remoteResponse);
      } on Failure catch (failure) {
        return Left(failure);
      }
    } else {
      return Left(NetworkFailure(
          "No internet connection. Please check your Wi-Fi or network and try again."));
    }
  }

  @override
  Future<Either<Failure, CreatePlanAndUsageLicensesResponse>>
      deletePlanAndUsageLicenses(int deleteId) async {
    if (await networkInfo.isConnected) {
      return await _deletePlanAndUsageLicenses(() {
        return remoteDataSource.deletePlanAndUsageLicensesData(deleteId);
      });
    } else {
     
      return Left(NetworkFailure(networkErrorMessage));
    }
  }

  Future<Either<Failure, CreatePlanAndUsageLicensesResponse>>
      _deletePlanAndUsageLicenses(
    _CreatePlanAndUsageLicensesDataSourceChooser getDataSource,
  ) async {
    if (await networkInfo.isConnected) {
      try {
        final remoteResponse = await getDataSource();
        return Right(remoteResponse);
      } on Failure catch (failure) {
        return Left(failure);
      }
    } else {
      return Left(NetworkFailure(
          "No internet connection. Please check your Wi-Fi or network and try again."));
    }
  }

  Future<Either<Failure, LicensesSubscriptionListResponse>>
  _getLicensesSubscriptionList(
      _getLicensesSubscriptionListDataSourceChooser getDataSource,
      ) async {
    if (await networkInfo.isConnected) {
      try {
        final remoteResponse = await getDataSource();
        return Right(remoteResponse);
      } on Failure catch (failure) {
        return Left(failure);
      }
    } else {
      return Left(NetworkFailure(
          "No internet connection. Please check your Wi-Fi or network and try again."));
    }
  }

  @override
  Future<Either<Failure, LicensesSubscriptionListResponse>> getLicensesSubscriptionList(GetLicensesSubscriptionListParams params) async{

      if (await networkInfo.isConnected) {
        return await _getLicensesSubscriptionList(() {
          return remoteDataSource.getLicensesSubscriptionList(params);
        });
      } else {
       
        return Left(NetworkFailure(networkErrorMessage));
      }
  }

  @override
  Future<Either<Failure, SubscriptionPlanPurchaseResponse>> getLicensesPaymentIntent(String params) async{
    if (await networkInfo.isConnected) {
      final remoteResponse = await remoteDataSource.getLicensesPaymentIntent(params);
      return Right(remoteResponse);
    } else {
     
      return Left(NetworkFailure(networkErrorMessage));
    }
  }

  @override
  Future<Either<Failure, VerifyPaymentResponse>> verifyPaymentStatus(LicensesVerifyPaymentStatusParams params) async{
    if (await networkInfo.isConnected) {
      final remoteResponse = await remoteDataSource.verifyPaymentStatus(params);
      return Right(remoteResponse);
    } else {
     
      return Left(NetworkFailure(networkErrorMessage));
    }
  }
}
