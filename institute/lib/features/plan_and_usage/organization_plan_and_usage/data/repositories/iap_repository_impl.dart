import 'package:in_app_purchase/in_app_purchase.dart';
import '../../domain/entites/subcription_entity.dart';
import '../../domain/repositories/iap_repository.dart';
import '../data_sources/remote/IapLocalDataSource.dart';


class IapRepositoryImpl implements IapRepository {
  final IapLocalDataSource localDataSource;

  IapRepositoryImpl(this.localDataSource);

  @override
  Stream<List<PurchaseDetails>> get purchaseStream =>
      localDataSource.purchaseStream;

  @override
  Future<List<ProductDetails>> getSubscriptions(Set<String> ids) async {
    final response = await localDataSource.queryProductDetails(ids);
        print("response--->${response.productDetails}");
    return response.productDetails;
  }

  @override
  Future<void> buySubscription(ProductDetails product) {
    return localDataSource.buySubscription(product);
  }

  @override
  Future<void> completePurchase(PurchaseDetails purchase) {
    return localDataSource.completePurchase(purchase);
  }

  @override
  Future<void> restoreSubscription() {
    print("Restore  subscription---in iap-->");
    return localDataSource.restorePurchases();
  }
}
