import 'package:in_app_purchase/in_app_purchase.dart';

import '../repositories/iap_repository.dart';

class RestoreSubscriptionUsecase {
  final IapRepository repository;

  RestoreSubscriptionUsecase(this.repository);

  Future<void> call() {
    return repository.restoreSubscription();
  }
}
