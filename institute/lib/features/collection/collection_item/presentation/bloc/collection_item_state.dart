import 'package:equatable/equatable.dart';
import 'package:tmo_institution/core/error/failures.dart';
import 'package:tmo_institution/features/collection/collection_item/data/models/CollectionItemData.dart';
import 'package:tmo_institution/features/collection/collection_sub_collection/data/models/SubCollectionListDataItems.dart';
import 'package:tmo_institution/features/signup/data/models/user/signup_response.dart';

abstract class CollectionItemState extends Equatable {
  const CollectionItemState();

  @override
  List<Object> get props => [];
}

class CollectionItemInitial extends CollectionItemState {}

final class CollectionItemListLoading extends CollectionItemState {}

final class SubCollectionListSuccess extends CollectionItemState {
  final List<SubCollectionListDataItems>? response;
  SubCollectionListSuccess(this.response);
}

final class CreateSubCollectionSuccess extends CollectionItemState {
  final SubCollectionListDataItems createdData;
  CreateSubCollectionSuccess(this.createdData);
}

final class CollectionItemListSuccess extends CollectionItemState {
  final List<CollectionItemData> response;
  const CollectionItemListSuccess(this.response);
}

final class UpdateSubCollectionSuccess extends CollectionItemState {
  final SubCollectionListDataItems createdData;
  final int updateId;
  const UpdateSubCollectionSuccess(this.createdData, this.updateId);
}

final class DeleteSubCollectionSuccess extends CollectionItemState {
  final int deleteId;
  DeleteSubCollectionSuccess(this.deleteId);
}


final class CheckAccessPlanSuccess extends CollectionItemState {
  final bool isActive;
  const CheckAccessPlanSuccess(this.isActive);
}
final class DeleteItemListSuccess extends CollectionItemState {
  final SignupResponse response;
  const DeleteItemListSuccess(this.response);
}

final class CollectionItemListFail extends CollectionItemState {
  final Failure failure;
  const CollectionItemListFail(this.failure);

  @override
  List<Object> get props => [failure];
}
