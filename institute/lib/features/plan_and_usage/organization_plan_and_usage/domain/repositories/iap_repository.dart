import 'package:in_app_purchase/in_app_purchase.dart';
import '../entites/subcription_entity.dart';

abstract class IapRepository {
  Future<List<ProductDetails>> getSubscriptions(Set<String> ids);
  Future<void> buySubscription(ProductDetails product);
  Future<void> restoreSubscription();
  Stream<List<PurchaseDetails>> get purchaseStream;
  Future<void> completePurchase(PurchaseDetails purchase);
}
