import 'package:in_app_purchase/in_app_purchase.dart';

import '../repositories/iap_repository.dart';

class ListenPurchasesUseCase {
  final IapRepository repository;

  ListenPurchasesUseCase(this.repository);

  Stream<List<PurchaseDetails>> call() {
    return repository.purchaseStream;
  }
}
