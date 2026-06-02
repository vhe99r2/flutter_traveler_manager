part of 'collection_item_number_bloc.dart';

@immutable
sealed class CollectionItemNumberEvent {}

class GetItemNumberListDataEvent extends CollectionItemNumberEvent {
  GetItemNumberListDataEvent();
}
class IncreaseIndexEvent extends CollectionItemNumberEvent {
  IncreaseIndexEvent();
}
