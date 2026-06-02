import 'package:dartz/dartz.dart';
import 'package:tmo_institution/features/collection/collection_owner/domain/use_cases/get_collection_owner_usecase.dart';
import 'package:tmo_institution/features/collection/collection_parent_set/data/models/create_parent_set/CreateCollectionParentSetResponse.dart';
import '../../../../../core/error/failures.dart';
import '../../data/models/CollectionParentSetListResponse.dart';
import '../use_cases/create_collection_parent_set_usecase.dart';

abstract class CollectionParentSetRepository {
  Future<Either<Failure, CollectionParentSetListResponse>>
      getCollectionParentSet(CollectionCommonListParams params);
  Future<Either<Failure, CreateCollectionParentSetResponse>>
      createCollectionParentSet(CreateCollectionParentSetParams params);
}
