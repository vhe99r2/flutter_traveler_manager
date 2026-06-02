import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:in_app_purchase/in_app_purchase.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../../data/models/ticket_invite_response.dart';
import '../repositories/location_repository.dart';

class GetInAppPurchaseProducts
    implements UseCase<List<ProductDetails>, Set<String>> {
  final LocationRepository repository;

  GetInAppPurchaseProducts(this.repository);

  @override
  Future<Either<Failure, List<ProductDetails>>> call(Set<String> productIds) async {
    return await repository.fetchProducts(productIds);
  }
}
