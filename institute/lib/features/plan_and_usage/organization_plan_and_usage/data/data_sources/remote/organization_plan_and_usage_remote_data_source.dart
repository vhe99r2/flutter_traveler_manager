import 'package:dio/dio.dart';
import 'package:tmo_institution/core/error/failures.dart';
import 'package:tmo_institution/core/network/end_points.dart';
import 'package:tmo_institution/features/plan_and_usage/organization_plan_and_usage/data/models/OrganizationPlanAndUsageDetailResponse.dart';
import 'package:tmo_institution/features/plan_and_usage/organization_plan_and_usage/data/models/data_usage/Data_usage_detail_response.dart';
import 'package:tmo_institution/features/plan_and_usage/organization_plan_and_usage/data/models/organization_plan_and_usage/Create_organization_plan_and_usage_response.dart';
import 'package:tmo_institution/features/plan_and_usage/organization_plan_and_usage/data/models/subscription_plans_purchase/Subscription_plan_purchase_response.dart';
import 'package:tmo_institution/features/plan_and_usage/organization_plan_and_usage/data/models/user_plans/plan_usage_response.dart';
import 'package:tmo_institution/features/plan_and_usage/organization_plan_and_usage/domain/use_cases/create_organization_plan_and_usage_usecase.dart';
import 'package:tmo_institution/features/plan_and_usage/organization_plan_and_usage/domain/use_cases/get_organization_plan_and_usage_detail_usecase.dart';
import '../../../../../../core/constant/strings.dart';
import '../../../../../../core/error/exceptions.dart';
import '../../../domain/use_cases/verify_payment_status_usecase.dart';
import '../../models/verifyPayment/verify_payment_response.dart';

abstract class OrganizationPlanAndUsageRemoteDataSource {
  Future<PlanUsageResponse> getOrganizationPlanAndUsage();
  Future<DataUsageDetailResponse> getOrganizationDataUsageDetail();
  Future<OrganizationPlanAndUsageDetailResponse>
      getOrganizationPlanAndUsageDetail(
          OrganizationPlanAndUsageDetailParams params);
  Future<CreateOrganizationPlanAndUsageResponse>
      creatOrganizationPlanAndUsageList(
          CreateOrganizationPlanAndUsageParams params);
  Future<CreateOrganizationPlanAndUsageResponse>
      updateOrganizationPlanAndUsageData(
          CreateOrganizationPlanAndUsageParams params, int updateId);
  Future<CreateOrganizationPlanAndUsageResponse>
      deleteOrganizationPlanAndUsageData(int updateId);
  Future<VerifyPaymentResponse> verifyPaymentStatus(VerifyPaymentStatusParams params);
  Future<SubscriptionPlanPurchaseResponse>subscriptionPurchase(String params);
}

class OrganizationPlanAndUsageRemoteDataSourceImpl
    implements OrganizationPlanAndUsageRemoteDataSource {
  final Dio client;
  OrganizationPlanAndUsageRemoteDataSourceImpl({required this.client});

  @override
  Future<PlanUsageResponse> getOrganizationPlanAndUsage() async {
    try {
      client.options.headers[NeedAuth] = true;
      final response = await client.get(EndPoints.getOrganizationPlanAndUsage);
      final authData = PlanUsageResponse.fromJson(response.data);
      return authData;
    } catch (e) {
      if (e is DioException) {
        if (e.response?.statusCode == 404) {
          var errorMessage = e.response?.data['message'];
          throw ExceptionFailure(errorMessage);
        } else if (e.response?.statusCode == 401) {
          var errorMessage = e.response?.data['message'];
          throw ExceptionFailure(errorMessage);
        } else if (e.response?.statusCode == 400) {
          var errorMessage = e.response?.data['message'];
          throw ExceptionFailure(errorMessage);
        } else {
          var errorMessage = e.response?.data['message'];
          throw ExceptionFailure(errorMessage);
        }
      } else {
        throw ServerFailure(unKnowErrorMessage);
      }
    }
  }

  @override
  Future<OrganizationPlanAndUsageDetailResponse>
      getOrganizationPlanAndUsageDetail(
          OrganizationPlanAndUsageDetailParams params) async {
    try {
      client.options.headers[NeedAuth] = true;
      final response =
          await client.get(EndPoints.detailOrganizationPlanAndUsage);
      final authData =
          OrganizationPlanAndUsageDetailResponse.fromJson(response.data);
      return authData;
    } catch (e) {
      if (e is DioException) {
        if (e.response?.statusCode == 404) {
          var errorMessage = e.response?.data['message'];
          throw ExceptionFailure(errorMessage);
        } else if (e.response?.statusCode == 401) {
          var errorMessage = e.response?.data['message'];
          throw ExceptionFailure(errorMessage);
        } else if (e.response?.statusCode == 400) {
          var errorMessage = e.response?.data['message'];
          throw ExceptionFailure(errorMessage);
        } else {
          var errorMessage = e.response?.data['message'];
          throw ExceptionFailure(errorMessage);
        }
      } else {
        throw ServerFailure(unKnowErrorMessage);
      }
    }
  }

  @override
  Future<CreateOrganizationPlanAndUsageResponse>
      creatOrganizationPlanAndUsageList(
          CreateOrganizationPlanAndUsageParams params) async {
    try {
      client.options.headers[NeedAuth] = true;
      final response = await client.post(
          EndPoints.createOrganizationPlanAndUsage,
          data: params.toJson());
      final authData =
          CreateOrganizationPlanAndUsageResponse.fromJson(response.data);
      return authData;
    } catch (e) {
      if (e is DioException) {
        if (e.response?.statusCode == 404) {
          var errorMessage = e.response?.data['message'];
          throw ExceptionFailure(errorMessage);
        } else if (e.response?.statusCode == 401) {
          var errorMessage = e.response?.data['message'];
          throw ExceptionFailure(errorMessage);
        } else if (e.response?.statusCode == 400) {
          var errorMessage = e.response?.data['message'];
          throw ExceptionFailure(errorMessage);
        } else {
          var errorMessage = e.response?.data['message'];
          throw ExceptionFailure(errorMessage);
        }
      } else {
        throw ServerFailure(unKnowErrorMessage);
      }
    }
  }

  @override
  Future<CreateOrganizationPlanAndUsageResponse>
      updateOrganizationPlanAndUsageData(
          CreateOrganizationPlanAndUsageParams params, int updateId) async {
    try {
      client.options.headers[NeedAuth] = true;
      final response = await client.put(
          EndPoints.updateOrganizationPlanAndUsage(updateId: updateId),
          data: params.toJson());
      final authData =
          CreateOrganizationPlanAndUsageResponse.fromJson(response.data);
      return authData;
    } catch (e) {
      if (e is DioException) {
        if (e.response?.statusCode == 404) {
          var errorMessage = e.response?.data['message'];
          throw ExceptionFailure(errorMessage);
        } else if (e.response?.statusCode == 401) {
          var errorMessage = e.response?.data['message'];
          throw ExceptionFailure(errorMessage);
        } else if (e.response?.statusCode == 400) {
          var errorMessage = e.response?.data['message'];
          throw ExceptionFailure(errorMessage);
        } else {
          var errorMessage = e.response?.data['message'];
          throw ExceptionFailure(errorMessage);
        }
      } else {
        throw ServerFailure(unKnowErrorMessage);
      }
    }
  }

  @override
  Future<CreateOrganizationPlanAndUsageResponse>
      deleteOrganizationPlanAndUsageData(int deleteId) async {
    try {
      client.options.headers[NeedAuth] = true;
      final response = await client
          .delete(EndPoints.deleteOrganizationPlanAndUsage(deleteId: deleteId));
      final authData =
          CreateOrganizationPlanAndUsageResponse.fromJson(response.data);
      return authData;
    } catch (e) {
      if (e is DioException) {
        if (e.response?.statusCode == 404) {
          var errorMessage = e.response?.data['message'];
          throw ExceptionFailure(errorMessage);
        } else if (e.response?.statusCode == 401) {
          var errorMessage = e.response?.data['message'];
          throw ExceptionFailure(errorMessage);
        } else if (e.response?.statusCode == 400) {
          var errorMessage = e.response?.data['message'];
          throw ExceptionFailure(errorMessage);
        } else {
          var errorMessage = e.response?.data['message'];
          throw ExceptionFailure(errorMessage);
        }
      } else {
        throw ServerFailure(unKnowErrorMessage);
      }
    }
  }

  @override
  Future<DataUsageDetailResponse> getOrganizationDataUsageDetail() async{
    try {
      client.options.headers[NeedAuth] = true;
      final response = await client
          .get(EndPoints.getOrganizationDataUsageDetail);
      final authData =
      DataUsageDetailResponse.fromJson(response.data);
      return authData;
    } catch (e) {
      if (e is DioException) {
        if (e.response?.statusCode == 404) {
          var errorMessage = e.response?.data['message'];
          throw ExceptionFailure(errorMessage);
        } else if (e.response?.statusCode == 401) {
          var errorMessage = e.response?.data['message'];
          throw ExceptionFailure(errorMessage);
        } else if (e.response?.statusCode == 400) {
          var errorMessage = e.response?.data['message'];
          throw ExceptionFailure(errorMessage);
        } else {
          var errorMessage = e.response?.data['message'];
          throw ExceptionFailure(errorMessage);
        }
      } else {
        throw ServerFailure(unKnowErrorMessage);
      }
    }
  }

  @override
  Future<VerifyPaymentResponse> verifyPaymentStatus(VerifyPaymentStatusParams params) async {
    try {
      client.options.headers[NeedAuth] = true;
      final response = await client.post(EndPoints.verifyReceipt, data: params.toJson());
      if (response.statusCode == 200 || response.statusCode == 201) {
        final result = VerifyPaymentResponse.fromJson(response.data);
        // Backend may return 200 but with a paymentStatus indicating expiry
        // (Apple webhook status 2 = Expired). Treat this as a known failure.
        final ps = result.data?.paymentStatus?.toLowerCase();
        if (ps == 'expired' || ps == 'inactive' || ps == 'failed') {
          throw ExceptionFailure(
              result.message ?? 'Subscription expired or payment failed.');
        }
        return result;
      } else if (response.statusCode == 400 || response.statusCode == 401) {
        throw CredentialFailure(unKnowErrorMessage);
      } else {
        throw ServerException();
      }
    } on DioException catch (e) {
      // 422 = backend received Apple status 2 (Expired) from webhook
      final msg = e.response?.data?['message']
          ?? e.response?.data?['error']
          ?? unKnowErrorMessage;
      throw ExceptionFailure(msg.toString());
    } on ExceptionFailure {
      rethrow;
    } on CredentialFailure {
      rethrow;
    } catch (_) {
      throw ServerFailure(unKnowErrorMessage);
    }
  }

  @override
  Future<SubscriptionPlanPurchaseResponse> subscriptionPurchase(String params) async{
    client.options.headers[NeedAuth] = true;

    final response = await client.post(EndPoints.subscriptionPlansPurchase, data: {"plan_id":int.tryParse(params)});
    if (response.statusCode == 200 || response.statusCode == 201) {
      return SubscriptionPlanPurchaseResponse.fromJson(response.data);
    } else if (response.statusCode == 400 || response.statusCode == 401) {
      throw CredentialFailure(unKnowErrorMessage);
    } else {
      throw ServerException();
    }
  }
}
