import 'package:dartz/dartz.dart';
import 'package:tmo_institution/core/error/failures.dart';
import 'package:tmo_institution/core/usecases/usecase.dart';
import 'package:tmo_institution/features/collection/collection_create_new_item/domain/repositories/repositories.dart';
import '../../data/models/collectionDetail/Collection_detail_response.dart';

class GetCollectionCreateNewItemDetailUsecases
    implements UseCase<CollectionDetailResponse, int> {
  final CollectionCreateNewItemRepository repository;
  GetCollectionCreateNewItemDetailUsecases(this.repository);

  @override
  Future<Either<Failure, CollectionDetailResponse>> call(int id) {
    return repository.onGetCollectionDetailId(id);
  }
}
