import 'package:tmo_institution/core/error/failures.dart';
import 'package:tmo_institution/features/collection/collection_move_this_item/data/models/CollectionMoveThisItemDataItems.dart';
import 'package:tmo_institution/features/collection/source/collelction_source_entity/data/models/SourceEntityDataItems.dart';

import '../../../collection_location/data/models/CollectionLocationItems.dart';
import '../../../source/collelction_source_entity/data/models/createSourceEntity/Create_source_entity_response.dart';

sealed class CollectionMoveThisItemState {}

final class CollectionMoveThisItemInitial extends CollectionMoveThisItemState {}

final class CollectionMoveThisItemLoading extends CollectionMoveThisItemState {}

final class CollectionMoveThisItemSuccess extends CollectionMoveThisItemState {
  final List<CollectionMoveThisItemDataItems> response;
  CollectionMoveThisItemSuccess(this.response);
}

final class CollectionMoveThisItemSourceEntityListSuccess
    extends CollectionMoveThisItemState {
  final List<SourceEntityDataItems> response;
  CollectionMoveThisItemSourceEntityListSuccess(this.response);
}

final class CreateCollectionMoveThisItemSuccess
    extends CollectionMoveThisItemState {
  final CollectionMoveThisItemDataItems createdData;
  CreateCollectionMoveThisItemSuccess(this.createdData);
}

final class UpadteCollectionMoveThisItemSuccess
    extends CollectionMoveThisItemState {
  final CollectionMoveThisItemDataItems updatedData;
  final int updateId;
  UpadteCollectionMoveThisItemSuccess(this.updatedData, this.updateId);
}

final class DeleteCollectionMoveThisItemSuccess
    extends CollectionMoveThisItemState {
  final int deleteId;

  DeleteCollectionMoveThisItemSuccess(this.deleteId);
}


final class CollectionMoveThisLocationListSuccess extends CollectionMoveThisItemState {
  final List<CollectionLocationItems> response;
  CollectionMoveThisLocationListSuccess(this.response);
}

final class CreateEntitySuccess extends CollectionMoveThisItemState {
  //final SourceEntityDataItems createdData;
  final CreateSourceEntityResponse response;
  CreateEntitySuccess(this.response);
}

final class UpdateEntitySuccess extends CollectionMoveThisItemState {
  //final SourceEntityDataItems createdData;
  final SourceEntityDataItems? reponse;
  final int updateId;
  UpdateEntitySuccess(this.reponse, this.updateId);
}

final class CollectionMoveThisItemFail extends CollectionMoveThisItemState {
  final Failure failure;
  CollectionMoveThisItemFail(this.failure);
  @override
  List<Object> get props => [failure];
}
