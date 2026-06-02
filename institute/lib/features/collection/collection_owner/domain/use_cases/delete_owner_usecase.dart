import 'package:dartz/dartz.dart';
import 'package:tmo_institution/features/collection/collection_owner/data/models/create_owner/Create_owner_response.dart';
import 'package:tmo_institution/features/collection/collection_owner/domain/repositories/collection_owner_repository.dart';
import '../../../../../../core/error/failures.dart';
import '../../../../../../core/usecases/usecase.dart';

class DeleteOwnerUsecase
    implements UseCase<CreateCollectionOwnerResponse, DeleteOwnerParams> {
  final CollectionOwnerRepository repository;
  DeleteOwnerUsecase(this.repository);

  @override
  Future<Either<Failure, CreateCollectionOwnerResponse>> call(
      DeleteOwnerParams params) async {
    return await repository.deleteOwner(params.deleteId);
  }
}

class DeleteOwnerParams {
  final int deleteId;
  DeleteOwnerParams({required this.deleteId});
}
