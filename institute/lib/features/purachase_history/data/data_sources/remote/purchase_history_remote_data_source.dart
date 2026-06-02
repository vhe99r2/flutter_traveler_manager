import 'package:dio/dio.dart';

import '../../../../../core/constant/strings.dart';
import '../../../../../core/error/failures.dart';
import '../../../../../core/network/end_points.dart';
import '../../../domain/use_case/get_purchase_history_usecase.dart';
import '../../model/purchase_history_response.dart';
import '../../model/subscription/Subcription_purchase_history_response.dart';

abstract class PurchaseHistoryRemoteDataSource {
  Future<SubcriptionPurchaseHistoryResponse> getPurchaseHistoryList(GetPurchaseHistoryParams params);
}


class PurchaseHistoryRemoteDataSourceImpl implements PurchaseHistoryRemoteDataSource{
  final Dio client;
  PurchaseHistoryRemoteDataSourceImpl({required this.client});
  @override
  Future<SubcriptionPurchaseHistoryResponse> getPurchaseHistoryList(GetPurchaseHistoryParams params) async{
    try {
      client.options.headers[NeedAuth] = true;
      final response = await client.get(EndPoints.purchaseHistory,
          queryParameters: params.toJson());
      final responseData = SubcriptionPurchaseHistoryResponse.fromJson(response.data);
      return responseData;
    } catch (e) {
      if (e is DioException) {
        var errorMessage = e.response?.data['message'] ?? 'Unknown error';
        switch (e.response?.statusCode) {
          case 404:
            throw ExceptionFailure('Resource not found: $errorMessage');
          case 401:
            throw ExceptionFailure('Unauthorized: $errorMessage');
          case 400:
            throw ExceptionFailure(errorMessage);
          default:
            throw ExceptionFailure(errorMessage);
        }
      } else {
        throw ServerFailure('An unknown error occurred');
      }
    }
  }


}
