import 'package:dartz/dartz.dart';
import 'package:tmo_institution/features/collection/collection_item_type/data/models/create_item_type/CreateCollectionItemTypeResponse.dart';
import 'package:tmo_institution/features/collection/collection_item_type/domain/use_cases/create_collection_item_type_usecase.dart';
import 'package:tmo_institution/features/collection/collection_owner/domain/use_cases/get_collection_owner_usecase.dart';
import '../../../../../core/error/failures.dart';
import '../../data/models/CollectionItemTypeListResponse.dart';

abstract class CollectionItemTypeRepository {
  Future<Either<Failure, CollectionItemTypeListResponse>> getCollectionItemType(
      CollectionCommonListParams params);
  Future<Either<Failure, CreateCollectionItemTypeResponse>>
      createCollectionItemType(CreateCollectionItemTypeParams params);
}
