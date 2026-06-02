import 'package:dartz/dartz.dart';
import 'package:tmo_institution/core/error/failures.dart';
import 'package:tmo_institution/core/usecases/usecase.dart';
import 'package:tmo_institution/features/collection/collection_create_new_item/data/models/collectionDetail/Collection_detail_response.dart';
import 'package:tmo_institution/features/collection/collection_create_new_item/domain/repositories/repositories.dart';

class UpdateCollectionCreateNewItemUsecase
    implements UseCase<CollectionDetailResponse, UpdateNewCollectionParams> {
  final CollectionCreateNewItemRepository repository;
  UpdateCollectionCreateNewItemUsecase(this.repository);

  @override
  Future<Either<Failure, CollectionDetailResponse>> call(
      UpdateNewCollectionParams params) {
    return repository.onUpdate(params);
  }
}

class UpdateNewCollectionParams {
  final int id;
  final String name;

  UpdateNewCollectionParams({
    required this.id,
    required this.name,
  });

  Map<String, dynamic> toJson() => {
        'name': name,
      };
}
