import 'package:dartz/dartz.dart';
import 'package:in_app_purchase/in_app_purchase.dart';
import 'package:tmo/core/usecases/usecase.dart';

import '../../../../core/error/failures.dart';
import '../repositories/location_repository.dart';

class GetCompletePurchase extends UseCase<void ,PurchaseDetails>{
  final LocationRepository repository;

  GetCompletePurchase(this.repository);

  @override
  Future<Either<Failure, void>> call(PurchaseDetails param) async {
    try {
      await repository.completePurchase(param);
      return const Right(null);
    } catch (e) {
      return Left(ServerFailure("Something went wrong"));
    }
  }
}