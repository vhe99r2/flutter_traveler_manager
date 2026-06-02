import 'package:dartz/dartz.dart';
import 'package:tmo_institution/features/collection/collection_owner/data/models/create_owner/Create_owner_response.dart';
import 'package:tmo_institution/features/collection/collection_owner/domain/repositories/collection_owner_repository.dart';
import 'package:tmo_institution/features/collection/collection_owner/domain/use_cases/create_collection_owner_usecase.dart';
import '../../../../../../core/error/failures.dart';
import '../../../../../../core/usecases/usecase.dart';

class UpdateOwnerUsecase
    implements UseCase<CreateCollectionOwnerResponse, UpdateOwnerParams> {
  final CollectionOwnerRepository repository;
  UpdateOwnerUsecase(this.repository);

  @override
  Future<Either<Failure, CreateCollectionOwnerResponse>> call(
      UpdateOwnerParams params) async {
    return await repository.updateOwner(params.updatedData, params.updateId);
  }
}

class UpdateOwnerParams {
  final CreateCollectionOwnerParams updatedData;
  final int updateId;
  UpdateOwnerParams({required this.updatedData, required this.updateId});
}
