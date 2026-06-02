import 'package:dartz/dartz.dart';
import 'package:tmo_institution/features/collection/collection_acquisition/data/models/CollectionAcquisitionResponse.dart';
import 'package:tmo_institution/features/collection/collection_acquisition/domain/repositories/collection_acquisition_repository.dart';
import 'package:tmo_institution/features/collection/collection_owner/domain/use_cases/get_collection_owner_usecase.dart';
import '../../../../../core/error/failures.dart';
import '../../../../../core/usecases/usecase.dart';

class GetCollectionAcquisitionUsecase
    implements
        UseCase<CollectionAcquisitionResponse, CollectionCommonListParams> {
  final CollectionAcquisitionRepository repository;
  GetCollectionAcquisitionUsecase(this.repository);

  @override
  Future<Either<Failure, CollectionAcquisitionResponse>> call(
      CollectionCommonListParams params) async {
    return await repository.getCollectionAcquisition(params);
  }
}
