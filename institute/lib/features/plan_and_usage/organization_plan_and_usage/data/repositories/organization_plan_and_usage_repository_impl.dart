import 'package:dartz/dartz.dart';
import 'package:tmo_institution/features/organization_permission_sets/data/models/AdminModuleResponse.dart';
import 'package:tmo_institution/features/plan_and_usage/organization_plan_and_usage/data/models/OrganizationPlanAndUsageDetailResponse.dart';
import 'package:tmo_institution/features/plan_and_usage/organization_plan_and_usage/data/models/data_usage/Data_usage_detail_response.dart';
import 'package:tmo_institution/features/plan_and_usage/organization_plan_and_usage/data/models/organization_plan_and_usage/Create_organization_plan_and_usage_response.dart';
import 'package:tmo_institution/features/plan_and_usage/organization_plan_and_usage/data/models/subscription_plans_purchase/Subscription_plan_purchase_response.dart';
import 'package:tmo_institution/features/plan_and_usage/organization_plan_and_usage/data/models/user_plans/plan_usage_response.dart';
import 'package:tmo_institution/features/plan_and_usage/organization_plan_and_usage/data/models/verifyPayment/verify_payment_response.dart';
import 'package:tmo_institution/features/plan_and_usage/organization_plan_and_usage/domain/repositories/organization_plan_and_usage_repository.dart';
import 'package:tmo_institution/features/plan_and_usage/organization_plan_and_usage/domain/use_cases/create_organization_plan_and_usage_usecase.dart';
import 'package:tmo_institution/features/plan_and_usage/organization_plan_and_usage/domain/use_cases/get_organization_plan_and_usage_detail_usecase.dart';
import 'package:tmo_institution/features/plan_and_usage/organization_plan_and_usage/domain/use_cases/verify_payment_status_usecase.dart';
import '../../../../../core/constant/strings.dart';
import '../../../../../core/error/failures.dart';
import '../../../../../core/network/network_info.dart';
import '../data_sources/remote/organization_plan_and_usage_remote_data_source.dart';


typedef _DataSourceChooser = Future<PlanUsageResponse>Function();
typedef _DataSourceDtaUsageDetailChooser = Future<DataUsageDetailResponse>Function();
typedef _DetailDataSourceChooser
    = Future<OrganizationPlanAndUsageDetailResponse> Function();

typedef _AdminModuleDataSourceChooser = Future<AdminModuleResponse> Function();

typedef _CreateOrganizationPlanAndUsageDataSourceChooser
    = Future<CreateOrganizationPlanAndUsageResponse> Function();

class OrganizationPlanAndUsageRepositoryImpl
    implements OrganizationPlanAndUsageRepository {
  final OrganizationPlanAndUsageRemoteDataSource remoteDataSource;
  final NetworkInfo networkInfo;

  OrganizationPlanAndUsageRepositoryImpl({
    required this.remoteDataSource,
    required this.networkInfo,
  });

  Future<Either<Failure, PlanUsageResponse>> _authenticate(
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
  Future<Either<Failure, OrganizationPlanAndUsageDetailResponse>>
      getOrganizationPlanAndUsageDetail(
          OrganizationPlanAndUsageDetailParams params) async {
    if (await networkInfo.isConnected) {
      return await _getOrganizationPlanAndUsageDetail(() {
        return remoteDataSource.getOrganizationPlanAndUsageDetail(params);
      });
    } else {
     
      return Left(NetworkFailure(networkErrorMessage));
    }
  }

  Future<Either<Failure, OrganizationPlanAndUsageDetailResponse>>
      _getOrganizationPlanAndUsageDetail(
    _DetailDataSourceChooser getDataSource,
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
  Future<Either<Failure, CreateOrganizationPlanAndUsageResponse>>
      createOrganizationPlanAndUsage(
          CreateOrganizationPlanAndUsageParams params) async {
    if (await networkInfo.isConnected) {
      return await _createOrganizationPlanAndUsage(() {
        return remoteDataSource.creatOrganizationPlanAndUsageList(params);
      });
    } else {
     
      return Left(NetworkFailure(networkErrorMessage));
    }
  }

  Future<Either<Failure, CreateOrganizationPlanAndUsageResponse>>
      _createOrganizationPlanAndUsage(
    _CreateOrganizationPlanAndUsageDataSourceChooser getDataSource,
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
  Future<Either<Failure, CreateOrganizationPlanAndUsageResponse>>
      updateOrganizationPlanAndUsage(
          CreateOrganizationPlanAndUsageParams params, int updateId) async {
    if (await networkInfo.isConnected) {
      return await _updateSource(() {
        return remoteDataSource.updateOrganizationPlanAndUsageData(
            params, updateId);
      });
    } else {
     
      return Left(NetworkFailure(networkErrorMessage));
    }
  }

  Future<Either<Failure, CreateOrganizationPlanAndUsageResponse>> _updateSource(
    _CreateOrganizationPlanAndUsageDataSourceChooser getDataSource,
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
  Future<Either<Failure, CreateOrganizationPlanAndUsageResponse>>
      deleteOrganizationPlanAndUsage(int deleteId) async {
    if (await networkInfo.isConnected) {
      return await _deleteOrganizationPlanAndUsage(() {
        return remoteDataSource.deleteOrganizationPlanAndUsageData(deleteId);
      });
    } else {
     
      return Left(NetworkFailure(networkErrorMessage));
    }
  }

  Future<Either<Failure, CreateOrganizationPlanAndUsageResponse>>
      _deleteOrganizationPlanAndUsage(
    _CreateOrganizationPlanAndUsageDataSourceChooser getDataSource,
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
  Future<Either<Failure, PlanUsageResponse>> getOrganizationUsagePlan() async{
    if (await networkInfo.isConnected) {
      return await _authenticate(() {
         return remoteDataSource.getOrganizationPlanAndUsage();
      });
    } else {
     
      return Left(NetworkFailure(networkErrorMessage));
    }
  }

  Future<Either<Failure, DataUsageDetailResponse>>
  _getOrganizationDataUsageDetail(
      _DataSourceDtaUsageDetailChooser getDataSource,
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
  Future<Either<Failure, DataUsageDetailResponse>> getOrganizationDataUsage() async{
    if (await networkInfo.isConnected) {
      return await _getOrganizationDataUsageDetail(() {
        return remoteDataSource.getOrganizationDataUsageDetail();
      });
    } else {
     
      return Left(NetworkFailure(networkErrorMessage));
    }
  }

  @override
  Future<Either<Failure, VerifyPaymentResponse>> verifyPaymentStatus(VerifyPaymentStatusParams params) async{
    if (await networkInfo.isConnected) {
      final remoteResponse = await remoteDataSource.verifyPaymentStatus(params);
      return Right(remoteResponse);
    } else {
     
      return Left(NetworkFailure(networkErrorMessage));
    }
  }

  @override
  Future<Either<Failure, SubscriptionPlanPurchaseResponse>> subscriptionPlanPurchase(String params) async{
    if (await networkInfo.isConnected) {
      final remoteResponse = await remoteDataSource.subscriptionPurchase(params);
      return Right(remoteResponse);
    } else {
     
      return Left(NetworkFailure(networkErrorMessage));
    }
  }


}
