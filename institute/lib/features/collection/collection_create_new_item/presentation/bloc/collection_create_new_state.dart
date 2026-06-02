import 'package:equatable/equatable.dart';
import 'package:tmo_institution/core/error/failures.dart';
import '../../../collection_item/data/models/CollectionDataItems.dart';

abstract class CollectionCreateNewItemState extends Equatable {
  @override
  List<Object?> get props => [];
}

class CollectionCreateNewItemPopupInitial
    extends CollectionCreateNewItemState {}

class CollectionCreateNewItemPopupLoading
    extends CollectionCreateNewItemState {}

class CollectionCreateNewItemPopupSuccess extends CollectionCreateNewItemState {
  final CollectionDataItems? collectionDataItems;
  CollectionCreateNewItemPopupSuccess(this.collectionDataItems);
  @override
  List<Object?> get props => [collectionDataItems];
}

class CollectionCreateNewItemPopupFailure extends CollectionCreateNewItemState {
  final Failure failure;

  CollectionCreateNewItemPopupFailure(this.failure);

  @override
  List<Object?> get props => [failure];
}

class CollectionUpdateDataSuccess extends CollectionCreateNewItemState {}

class GetCollectionDataSuccess extends CollectionCreateNewItemState {
  final CollectionDataItems collectionDataItems;
  GetCollectionDataSuccess(this.collectionDataItems);
  @override
  List<Object?> get props => [collectionDataItems];
}
