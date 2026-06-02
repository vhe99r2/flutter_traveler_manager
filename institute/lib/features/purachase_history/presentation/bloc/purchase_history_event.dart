part of 'purchase_history_bloc.dart';

@immutable
sealed class PurchaseHistoryEvent {}

class GetPurchaseHistoryEvent extends PurchaseHistoryEvent {
  GetPurchaseHistoryEvent();
}
