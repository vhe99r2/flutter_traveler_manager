import 'package:dartz/dartz.dart';
import 'package:tmo_institution/features/collection/collection_acquisition/data/models/create_acquisition/Create_acquisition_response.dart';
import 'package:tmo_institution/features/collection/collection_acquisition/domain/repositories/collection_acquisition_repository.dart';
import 'package:tmo_institution/features/collection/collection_acquisition/domain/use_cases/create_collection_acquisition_usecase.dart';
import '../../../../../../core/error/failures.dart';
import '../../../../../../core/usecases/usecase.dart';

class UpdateAcquisitionUsecase
    implements
        UseCase<CreateCollectionAcquisitionResponse, UpdateAcquisitionParams> {
  final CollectionAcquisitionRepository repository;
  UpdateAcquisitionUsecase(this.repository);

  @override
  Future<Either<Failure, CreateCollectionAcquisitionResponse>> call(
      UpdateAcquisitionParams params) async {
    return await repository.updateAcquisition(
        params.updatedData, params.updateId);
  }
}

class UpdateAcquisitionParams {
  final CreateCollectionAcquisitionParams updatedData;
  final int updateId;
  UpdateAcquisitionParams({required this.updatedData, required this.updateId});
}
