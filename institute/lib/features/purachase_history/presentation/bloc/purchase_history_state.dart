part of 'purchase_history_bloc.dart';

@immutable
sealed class PurchaseHistoryState {}

final class PurchaseHistoryInitial extends PurchaseHistoryState {}

class PurchaseHistoryLoading extends PurchaseHistoryState {

}

class PurchaseHistoryLoaded extends PurchaseHistoryState {

  final List<SubscriptionHistoryData> items;

  PurchaseHistoryLoaded(this.items);
}

class PurchaseHistoryError extends PurchaseHistoryState {
  final String message;
  PurchaseHistoryError(this.message);
}