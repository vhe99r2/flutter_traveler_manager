import 'package:in_app_purchase/in_app_purchase.dart';

import '../repositories/location_repository.dart';

class ListenPurchaseUpdates {
  final LocationRepository repository;

  ListenPurchaseUpdates(this.repository);

  Stream<List<PurchaseDetails>> call() {
    return repository.purchaseUpdates;
  }
}