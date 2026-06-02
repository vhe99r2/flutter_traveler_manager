part of 'collection_item_number_bloc.dart';

@immutable
sealed class CollectionItemNumberState {}

final class CollectionItemNumberInitial extends CollectionItemNumberState {}

final class ItemNumberListLoading extends CollectionItemNumberState {}

final class ItemNumberListFail extends CollectionItemNumberState {
  final Failure failure;
  ItemNumberListFail(this.failure);
  @override
  List<Object> get props => [failure];
}
final class IncreaseIndexSuccessStete extends CollectionItemNumberState {}

