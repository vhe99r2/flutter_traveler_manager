import 'package:dartz/dartz.dart';
import 'package:tmo_institution/features/collection/collection_move_this_item/data/models/create_move_this_item/Create_move_this_item_response.dart';
import 'package:tmo_institution/features/collection/collection_move_this_item/domain/repositories/collection_move_this_item_repository.dart';
import '../../../../../../core/error/failures.dart';
import '../../../../../../core/usecases/usecase.dart';

class DeleteMoveThisItemUsecase
    implements
        UseCase<CreateCollectionMoveThisItemResponse,
            DeleteMoveThisItemParams> {
  final CollectionMoveThisItemRepository repository;
  DeleteMoveThisItemUsecase(this.repository);

  @override
  Future<Either<Failure, CreateCollectionMoveThisItemResponse>> call(
      DeleteMoveThisItemParams params) async {
    return await repository.deleteMoveThisItem(params.deleteId);
  }
}

class DeleteMoveThisItemParams {
  final int deleteId;
  DeleteMoveThisItemParams({required this.deleteId});
}
