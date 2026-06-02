import 'package:dartz/dartz.dart';
import 'package:tmo_institution/features/collection/collection_acquisition/data/models/create_acquisition/Create_acquisition_response.dart';
import 'package:tmo_institution/features/collection/collection_acquisition/domain/repositories/collection_acquisition_repository.dart';
import '../../../../../../core/error/failures.dart';
import '../../../../../../core/usecases/usecase.dart';

class DeleteAcquisitionUsecase
    implements
        UseCase<CreateCollectionAcquisitionResponse, DeleteAcquisitionParams> {
  final CollectionAcquisitionRepository repository;
  DeleteAcquisitionUsecase(this.repository);

  @override
  Future<Either<Failure, CreateCollectionAcquisitionResponse>> call(
      DeleteAcquisitionParams params) async {
    return await repository.deleteAcquisition(params.deleteId);
  }
}

class DeleteAcquisitionParams {
  final int deleteId;
  DeleteAcquisitionParams({required this.deleteId});
}
