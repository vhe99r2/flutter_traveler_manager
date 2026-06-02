import 'package:dartz/dartz.dart';
import 'package:tmo_institution/features/collection/collection_barcode/data/models/CollectionBarcodeListResponse.dart';
import 'package:tmo_institution/features/collection/collection_barcode/domain/repositories/collection_barcode_repository.dart';
import 'package:tmo_institution/features/collection/collection_owner/domain/use_cases/get_collection_owner_usecase.dart';
import '../../../../../core/constant/strings.dart';
import '../../../../../core/error/failures.dart';
import '../../../../../core/network/network_info.dart';
import '../data_sources/remote/collection_barcode_remote_data_source.dart';
import '../models/CreateBarcodeResponse.dart';

typedef _DataSourceChooser = Future<CollectionBarcodeListResponse> Function();
typedef _CreateBarcodeDataSourceChooser = Future<CreateBarcodeResponse>
    Function();

class CollectionBarcodeRepositoryImpl implements CollectionBarcodeRepository {
  final CollectionBarcodeRemoteDataSource remoteDataSource;
  final NetworkInfo networkInfo;

  CollectionBarcodeRepositoryImpl({
    required this.remoteDataSource,
    required this.networkInfo,
  });

  Future<Either<Failure, CollectionBarcodeListResponse>> _authenticate(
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
  Future<Either<Failure, CollectionBarcodeListResponse>> getCollectionBarcode(
      CollectionCommonListParams params) async {
    if (await networkInfo.isConnected) {
      return await _authenticate(() {
        return remoteDataSource.getCollectionBarcodeList(params);
      });
    } else {
     
      return Left(NetworkFailure(networkErrorMessage));
    }
  }

  @override
  Future<Either<Failure, CreateBarcodeResponse>>
      createCollectionBarcode() async {
    if (await networkInfo.isConnected) {
      return await _createBarcode(() {
        return remoteDataSource.createBarcode();
      });
    } else {
     
      return Left(NetworkFailure(networkErrorMessage));
    }
  }

  Future<Either<Failure, CreateBarcodeResponse>> _createBarcode(
    _CreateBarcodeDataSourceChooser getDataSource,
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
}
