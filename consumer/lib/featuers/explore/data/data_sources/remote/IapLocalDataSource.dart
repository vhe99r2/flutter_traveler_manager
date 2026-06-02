import 'dart:async';
import 'package:in_app_purchase/in_app_purchase.dart';

class IapLocalDataSource {
  final InAppPurchase _iap = InAppPurchase.instance;

  Stream<List<PurchaseDetails>> get purchaseStream => _iap.purchaseStream;

  Future<bool> isAvailable() => _iap.isAvailable();

  Future<ProductDetailsResponse> queryProductDetails(Set<String> ids) {
    return _iap.queryProductDetails(ids);
  }

  Future<void> buyProduct(ProductDetails product)  {
    final purchaseParam = PurchaseParam(productDetails: product);
    return   _iap.buyConsumable(purchaseParam: purchaseParam, autoConsume: true);
  }

  Future<void> restorePurchases() {
    return _iap.restorePurchases();
  }

  /// Acknowledge / complete purchases (Android requires acknowledge).
  Future<void> completePurchase(PurchaseDetails purchase) {
    if (purchase.pendingCompletePurchase) {
      return _iap.completePurchase(purchase);
    }
    return Future.value();
  }
}
