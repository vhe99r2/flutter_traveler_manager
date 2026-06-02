import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:tmo_institution/features/collection/collection_move_this_item/data/models/CollectionMoveThisItemResponse.dart';
import 'package:tmo_institution/features/collection/collection_move_this_item/domain/repositories/collection_move_this_item_repository.dart';
import '../../../../../core/error/failures.dart';
import '../../../../../core/usecases/usecase.dart';

class GetCollectionMoveThisItemUsecase
    implements
        UseCase<CollectionMoveThisItemResponse,
            CollectionMoveThisItemStatusParams> {
  final CollectionMoveThisItemRepository repository;
  GetCollectionMoveThisItemUsecase(this.repository);

  @override
  Future<Either<Failure, CollectionMoveThisItemResponse>> call(
      CollectionMoveThisItemStatusParams params) async {
    return await repository.getCollectionMoveThisItem(params);
  }
}

class CollectionMoveThisItemStatusParams extends Equatable {
  final String statusType;
  const CollectionMoveThisItemStatusParams({required this.statusType});

  Map<String, dynamic> toJson() => {"status_type": statusType};

  @override
  List<Object?> get props => [statusType];
}
