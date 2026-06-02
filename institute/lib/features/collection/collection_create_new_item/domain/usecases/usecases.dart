import 'package:dartz/dartz.dart';
import 'package:tmo_institution/core/error/failures.dart';
import 'package:tmo_institution/core/usecases/usecase.dart';
import 'package:tmo_institution/features/collection/collection_create_new_item/domain/repositories/repositories.dart';
import '../../data/models/collectionDetail/Collection_detail_response.dart';

class CollectionCreateNewItemUsecase
    implements UseCase<CollectionDetailResponse, CreateNewCollectionParams> {
  final CollectionCreateNewItemRepository repository;
  CollectionCreateNewItemUsecase(this.repository);

  @override
  Future<Either<Failure, CollectionDetailResponse>> call(
      CreateNewCollectionParams params) {
    return repository.onSubmit(params);
  }
}

class CreateNewCollectionParams {
  final String name;
  final int itemType;
  CreateNewCollectionParams({required this.name, required this.itemType});

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'itemType': itemType,
    };
  }
}
