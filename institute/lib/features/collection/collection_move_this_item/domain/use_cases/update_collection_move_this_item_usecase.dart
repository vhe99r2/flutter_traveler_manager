import 'package:dartz/dartz.dart';
import 'package:tmo_institution/features/collection/collection_move_this_item/data/models/create_move_this_item/Create_move_this_item_response.dart';
import 'package:tmo_institution/features/collection/collection_move_this_item/domain/repositories/collection_move_this_item_repository.dart';
import 'package:tmo_institution/features/collection/collection_move_this_item/domain/use_cases/get_collection_collection_move_source_usecase.dart';
import '../../../../../../core/error/failures.dart';
import '../../../../../../core/usecases/usecase.dart';

class UpdateMoveThisItemUsecase
    implements
        UseCase<CreateCollectionMoveThisItemResponse,
            UpdateMoveThisItemParams> {
  final CollectionMoveThisItemRepository repository;
  UpdateMoveThisItemUsecase(this.repository);

  @override
  Future<Either<Failure, CreateCollectionMoveThisItemResponse>> call(
      UpdateMoveThisItemParams params) async {
    return await repository.updateMoveThisItem(
        params.updatedData, params.updateId);
  }
}

class UpdateMoveThisItemParams {
  final CreateCollectionMoveThisItemParams updatedData;
  final int updateId;
  UpdateMoveThisItemParams({required this.updatedData, required this.updateId});
}
