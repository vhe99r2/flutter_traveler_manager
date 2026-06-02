import 'package:dartz/dartz.dart';
import 'package:tmo_institution/features/collection/collection_owner/domain/use_cases/get_collection_owner_usecase.dart';
import '../../../../../core/error/failures.dart';
import '../../data/models/CollectionBarcodeListResponse.dart';
import '../../data/models/CreateBarcodeResponse.dart';

abstract class CollectionBarcodeRepository {
  Future<Either<Failure, CollectionBarcodeListResponse>> getCollectionBarcode(
      CollectionCommonListParams params);
  Future<Either<Failure, CreateBarcodeResponse>> createCollectionBarcode();
}
