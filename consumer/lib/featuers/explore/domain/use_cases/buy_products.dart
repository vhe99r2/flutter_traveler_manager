import 'package:dartz/dartz.dart';
import 'package:in_app_purchase/in_app_purchase.dart';
import 'package:tmo/core/usecases/usecase.dart';

import '../../../../core/error/failures.dart';
import '../repositories/location_repository.dart';

class BuyProducts extends UseCase<void ,ProductDetails>{
  final LocationRepository repository;

  BuyProducts(this.repository);

  @override
  Future<Either<Failure, void>> call(ProductDetails param) async {
    try {
      await repository.buy(param);
      return  const Right(null);
    } catch (e) {
      return Left(ServerFailure("Something went wrong"));
    }
  }
}