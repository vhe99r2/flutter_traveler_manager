import 'package:dartz/dartz.dart';
import 'package:tmo_institution/features/collection/collection_acquisition/data/models/CollectionAcquisitionResponse.dart';
import 'package:tmo_institution/features/collection/collection_acquisition/data/models/create_acquisition/Create_acquisition_response.dart';
import 'package:tmo_institution/features/collection/collection_acquisition/domain/use_cases/create_collection_acquisition_usecase.dart';
import 'package:tmo_institution/features/collection/collection_owner/domain/use_cases/get_collection_owner_usecase.dart';
import '../../../../../core/error/failures.dart';

abstract class CollectionAcquisitionRepository {
  Future<Either<Failure, CollectionAcquisitionResponse>>
      getCollectionAcquisition(CollectionCommonListParams params);
  Future<Either<Failure, CreateCollectionAcquisitionResponse>>
      createCollectionAcquisition(CreateCollectionAcquisitionParams params);
  Future<Either<Failure, CreateCollectionAcquisitionResponse>>
      updateAcquisition(CreateCollectionAcquisitionParams params, int updateId);
  Future<Either<Failure, CreateCollectionAcquisitionResponse>>
      deleteAcquisition(int updateId);
}
