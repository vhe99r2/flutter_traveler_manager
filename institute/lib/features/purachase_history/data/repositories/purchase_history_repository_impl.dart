 import 'package:dartz/dartz.dart';


import '../../../../core/constant/strings.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/network/network_info.dart';
import '../../domain/repositories/purchase_history_repository.dart';
import '../../domain/use_case/get_purchase_history_usecase.dart';
import '../data_sources/remote/purchase_history_remote_data_source.dart';
import '../model/purchase_history_response.dart';
import '../model/subscription/Subcription_purchase_history_response.dart';

 typedef _GetPurchaseHistoryResponseSourceChooser = Future<SubcriptionPurchaseHistoryResponse>
 Function();


class PurchaseHistoryRepositoryImpl implements PurchaseHistoryRepository {

  final PurchaseHistoryRemoteDataSource remoteDataSource;
  final NetworkInfo networkInfo;

  PurchaseHistoryRepositoryImpl(
      {required this.remoteDataSource, required this.networkInfo});

  @override
  Future<Either<Failure, SubcriptionPurchaseHistoryResponse>> getPurchaseHistoryList(
      GetPurchaseHistoryParams prams) async {
    if (await networkInfo.isConnected) {
      return await getPurchaseHistory(() {
        return remoteDataSource.getPurchaseHistoryList(prams);
      });
    } else {
     
      return Left(NetworkFailure(networkErrorMessage));
    }
  }

  Future<Either<Failure, SubcriptionPurchaseHistoryResponse>> getPurchaseHistory(
      _GetPurchaseHistoryResponseSourceChooser getDataSource,) async {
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


}