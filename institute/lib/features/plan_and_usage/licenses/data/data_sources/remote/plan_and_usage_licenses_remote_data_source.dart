import 'package:dio/dio.dart';
import 'package:tmo_institution/core/error/failures.dart';
import 'package:tmo_institution/core/network/end_points.dart';
import 'package:tmo_institution/features/plan_and_usage/licenses/data/models/PlanAndUsageLicensesResponse.dart';
import 'package:tmo_institution/features/plan_and_usage/licenses/data/models/create_licenses/PlanAndUsageLicensesresponse.dart';
import 'package:tmo_institution/features/plan_and_usage/licenses/data/models/licenses_subscription_list/licenses_subscription_list_response.dart';
import 'package:tmo_institution/features/plan_and_usage/licenses/domain/use_cases/create_plan_and_usage_licenses_usecase.dart';
import 'package:tmo_institution/features/plan_and_usage/licenses/domain/use_cases/get_plan_and_usage_licenses_usecase.dart';
import 'package:tmo_institution/features/plan_and_usage/licenses/domain/use_cases/licenses_verify_payment_status_usecase.dart';
import '../../../../../../core/constant/strings.dart';
import '../../../../../../core/error/exceptions.dart';
import '../../../../organization_plan_and_usage/data/models/subscription_plans_purchase/Subscription_plan_purchase_response.dart';
import '../../../../organization_plan_and_usage/data/models/verifyPayment/verify_payment_response.dart';
import '../../../domain/use_cases/get_licenses_subscription_list_usecase.dart';

abstract class PlanAndUsageLicensesRemoteDataSource {
  Future<PlanAndUsageLicensesResponse> getPlanAndUsageLicensesList(
      PlanAndUsageLicensesCommonListParams params);
  Future<CreatePlanAndUsageLicensesResponse> creatPlanAndUsageLicensesList(
      CreatePlanAndUsageLicensesParams params);
  Future<CreatePlanAndUsageLicensesResponse> deletePlanAndUsageLicensesData(
      int updateId);
  Future<LicensesSubscriptionListResponse> getLicensesSubscriptionList(GetLicensesSubscriptionListParams params);
  Future<SubscriptionPlanPurchaseResponse>getLicensesPaymentIntent(String params);
  Future<VerifyPaymentResponse> verifyPaymentStatus(LicensesVerifyPaymentStatusParams params);

}

class PlanAndUsageLicensesRemoteDataSourceImpl
    implements PlanAndUsageLicensesRemoteDataSource {
  final Dio client;
  PlanAndUsageLicensesRemoteDataSourceImpl({required this.client});

  @override
  Future<PlanAndUsageLicensesResponse> getPlanAndUsageLicensesList(
      PlanAndUsageLicensesCommonListParams params) async {
    try {
      client.options.headers[NeedAuth] = true;
      final response = await client.get(EndPoints.getLicenses,
          queryParameters: params.toJson());
      final authData = PlanAndUsageLicensesResponse.fromJson(response.data);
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
  Future<CreatePlanAndUsageLicensesResponse> creatPlanAndUsageLicensesList(
      CreatePlanAndUsageLicensesParams params) async {
    try {
      client.options.headers[NeedAuth] = true;
      final response =
          await client.post(EndPoints.createLicenses, data: params.toJson());
      final authData =
          CreatePlanAndUsageLicensesResponse.fromJson(response.data);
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
  Future<CreatePlanAndUsageLicensesResponse> deletePlanAndUsageLicensesData(
      int deleteId) async {
    try {
      client.options.headers[NeedAuth] = true;
      final response =
          await client.delete(EndPoints.deleteLicenses(deleteId: deleteId));
      final authData =
          CreatePlanAndUsageLicensesResponse.fromJson(response.data);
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
  Future<LicensesSubscriptionListResponse> getLicensesSubscriptionList(GetLicensesSubscriptionListParams params) async {
    try {
      client.options.headers[NeedAuth] = true;
      final response =
      await client.get(EndPoints.getLicensesSubscriptionList,queryParameters: params.toJson());
      final authData =
      LicensesSubscriptionListResponse.fromJson(response.data);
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
  Future<SubscriptionPlanPurchaseResponse> getLicensesPaymentIntent(String params) async{
    client.options.headers[NeedAuth] = true;

    final response = await client.post(EndPoints.licensePaymentIntent, data: {"plan_id":params});
    if (response.statusCode == 200 || response.statusCode == 201) {
      return SubscriptionPlanPurchaseResponse.fromJson(response.data);
    } else if (response.statusCode == 400 || response.statusCode == 401) {
      throw CredentialFailure(unKnowErrorMessage);
    } else {
      throw ServerException();
    }
  }

  @override
  Future<VerifyPaymentResponse> verifyPaymentStatus(LicensesVerifyPaymentStatusParams params) async {
    try {
      client.options.headers[NeedAuth] = true;
      final response = await client.post(EndPoints.licensesVerifyReceipt, data: params.toJson());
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
}
