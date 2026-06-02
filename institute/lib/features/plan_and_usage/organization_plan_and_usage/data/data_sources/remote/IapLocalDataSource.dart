import 'dart:async';
import 'package:in_app_purchase/in_app_purchase.dart';

class IapLocalDataSource {
  final InAppPurchase _iap = InAppPurchase.instance;

  /// Purchase updates stream
  Stream<List<PurchaseDetails>> get purchaseStream => _iap.purchaseStream;

  /// Check store availability
  Future<bool> isAvailable() => _iap.isAvailable();

  /// Fetch subscription products
  Future<ProductDetailsResponse> queryProductDetails(Set<String> ids) {
    return _iap.queryProductDetails(ids);
  }

  /// Buy subscription (auto-renewable).
  /// iOS auto-renewable subscriptions must use buyNonConsumable.
  /// buyConsumable is not usable here because iOS enforces autoConsume=true
  /// which conflicts with our manual completePurchase flow.
  Future<void> buySubscription(ProductDetails product) {
    final purchaseParam = PurchaseParam(
      productDetails: product,
    );

    return _iap.buyNonConsumable(
      purchaseParam: purchaseParam,
    );
  }

  /// Restore subscriptions (important for iOS)
  Future<void> restorePurchases() {
    print("Restore  subscription---in iap-->");
    return _iap.restorePurchases();
  }

  /// Complete / acknowledge purchase
  /// REQUIRED on Android
  Future<void> completePurchase(PurchaseDetails purchase) async {
    if (purchase.pendingCompletePurchase) {
      await _iap.completePurchase(purchase);
    }
  }
}
