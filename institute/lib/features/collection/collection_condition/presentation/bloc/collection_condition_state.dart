part of 'collection_condition_bloc.dart';

@immutable
sealed class CollectionConditionState {}

final class CollectionConditionInitial extends CollectionConditionState {}

final class ConditionListLoading extends CollectionConditionState {}

final class ConditionListSuccess extends CollectionConditionState {
  final List<ConditionListDataItem> response;
  ConditionListSuccess(this.response);
}

final class CreateConditionSuccess extends CollectionConditionState {
  final ConditionListDataItem createdData;
  CreateConditionSuccess(this.createdData);
}

final class UpdateConditionSuccess extends CollectionConditionState {
  final ConditionListDataItem createdData;
  final int updateId;
  UpdateConditionSuccess(this.createdData, this.updateId);
}

final class DeleteConditionSuccess extends CollectionConditionState {
  final int deleteId;

  DeleteConditionSuccess(this.deleteId);
}

final class ConditionListFail extends CollectionConditionState {
  final Failure failure;
  ConditionListFail(this.failure);
  @override
  List<Object> get props => [failure];
}
