import 'package:dartz/dartz.dart';
import 'package:tmo_institution/features/collection/collection_barcode/domain/repositories/collection_barcode_repository.dart';
import 'package:tmo_institution/features/collection/collection_owner/domain/use_cases/get_collection_owner_usecase.dart';
import '../../../../../core/error/failures.dart';
import '../../../../../core/usecases/usecase.dart';
import '../../data/models/CollectionBarcodeListResponse.dart';

class GetCollectionBarcodeListUsecase
    implements
        UseCase<CollectionBarcodeListResponse, CollectionCommonListParams> {
  final CollectionBarcodeRepository repository;
  GetCollectionBarcodeListUsecase(this.repository);

  @override
  Future<Either<Failure, CollectionBarcodeListResponse>> call(
      CollectionCommonListParams params) async {
    return await repository.getCollectionBarcode(params);
  }
}
