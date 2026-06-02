import 'package:in_app_purchase/in_app_purchase.dart';

import '../entites/subcription_entity.dart';
import '../repositories/iap_repository.dart';

class GetSubscriptionsUseCase {
  final IapRepository repository;

  GetSubscriptionsUseCase(this.repository);

  Future<List<ProductDetails>> call(Set<String> ids) {
    return repository.getSubscriptions(ids);
  }
}
