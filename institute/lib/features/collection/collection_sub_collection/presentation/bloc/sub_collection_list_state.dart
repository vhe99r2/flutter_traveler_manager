part of 'sub_collection_list_bloc.dart';

@immutable
sealed class SubCollectionListState {}

final class SubCollectionListInitial extends SubCollectionListState {}

final class SubCollectionListLoading extends SubCollectionListState {}

final class SubCollectionListSuccess extends SubCollectionListState {
  final List<SubCollectionListDataItems> response;
  SubCollectionListSuccess(this.response);
}

final class CreateSubCollectionSuccess extends SubCollectionListState {
  final SubCollectionListDataItems createdData;
  CreateSubCollectionSuccess(this.createdData);
}

final class UpdateSubCollectionSuccess extends SubCollectionListState {
  final SubCollectionListDataItems createdData;
  final int updateId;
  UpdateSubCollectionSuccess(this.createdData, this.updateId);
}

final class DeleteSubCollectionSuccess extends SubCollectionListState {
  final int deleteId;

  DeleteSubCollectionSuccess(this.deleteId);
}

final class SubCollectionListFail extends SubCollectionListState {
  final Failure failure;
  SubCollectionListFail(this.failure);
  @override
  List<Object> get props => [failure];
}
