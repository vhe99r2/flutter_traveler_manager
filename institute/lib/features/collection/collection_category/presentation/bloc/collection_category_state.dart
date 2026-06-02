part of 'collection_category_bloc.dart';

@immutable
sealed class CollectionCategoryState {}

final class CollectionCategoryInitial extends CollectionCategoryState {}

final class CategoryListLoading extends CollectionCategoryState {}

final class CategoryListSuccess extends CollectionCategoryState {
  final List<CreateCategoryData> response;
  CategoryListSuccess(this.response);
}

final class CreateCategorySuccess extends CollectionCategoryState {
  final CreateCategoryData createdData;
  CreateCategorySuccess(this.createdData);
}

final class UpadteCategorySuccess extends CollectionCategoryState {
  final CreateCategoryData updatedData;
  final int updateId;
  UpadteCategorySuccess(this.updatedData, this.updateId);
}

final class DeleteCategorySuccess extends CollectionCategoryState {
  final int deleteId;

  DeleteCategorySuccess(this.deleteId);
}

final class CategoryListFail extends CollectionCategoryState {
  final Failure failure;
  CategoryListFail(this.failure);
  @override
  List<Object> get props => [failure];
}
