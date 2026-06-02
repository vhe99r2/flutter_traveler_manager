import 'package:dartz/dartz.dart';
import 'package:tmo_institution/features/collection/collection_move_this_item/data/models/CollectionMoveThisItemResponse.dart';
import 'package:tmo_institution/features/collection/collection_move_this_item/data/models/create_move_this_item/Create_move_this_item_response.dart';
import 'package:tmo_institution/features/collection/collection_move_this_item/domain/use_cases/get_collection_collection_move_source_usecase.dart';
import 'package:tmo_institution/features/collection/collection_move_this_item/domain/use_cases/get_collection_collection_move_item_usecase.dart';
import 'package:tmo_institution/features/collection/source/collelction_source_entity/data/models/Source_entity_list_response.dart';
import 'package:tmo_institution/features/collection/source/collelction_source_entity/domain/use_cases/get_source_entity_list_usecase.dart';
import '../../../../../core/error/failures.dart';

abstract class CollectionMoveThisItemRepository {
  Future<Either<Failure, CollectionMoveThisItemResponse>>
      getCollectionMoveThisItem(CollectionMoveThisItemStatusParams params);
  Future<Either<Failure, SourceEntityListResponse>>
      getCollectionMoveThisSourceList(SourceEntityListParams params);
  Future<Either<Failure, CreateCollectionMoveThisItemResponse>>
      updateMoveThisItem(
          CreateCollectionMoveThisItemParams params, int updateId);
  Future<Either<Failure, CreateCollectionMoveThisItemResponse>>
      deleteMoveThisItem(int updateId);
}
