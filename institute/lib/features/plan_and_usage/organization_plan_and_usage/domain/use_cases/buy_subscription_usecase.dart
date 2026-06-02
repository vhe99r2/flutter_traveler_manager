import 'package:in_app_purchase/in_app_purchase.dart';

import '../repositories/iap_repository.dart';

class BuySubscriptionUseCase {
  final IapRepository repository;

  BuySubscriptionUseCase(this.repository);

  Future<void> call(ProductDetails product) {
    return repository.buySubscription(product);
  }
}
