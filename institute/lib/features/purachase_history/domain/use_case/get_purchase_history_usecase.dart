
import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../../data/model/purchase_history_response.dart';
import '../../data/model/subscription/Subcription_purchase_history_response.dart';
import '../repositories/purchase_history_repository.dart';

class GetPurchaseHistoryUseCase  extends UseCase<SubcriptionPurchaseHistoryResponse,GetPurchaseHistoryParams>{

  final PurchaseHistoryRepository repository;
  GetPurchaseHistoryUseCase(this.repository);

  @override
  Future<Either<Failure, SubcriptionPurchaseHistoryResponse>> call(GetPurchaseHistoryParams params) {
  return repository.getPurchaseHistoryList(params);
  }

}

class GetPurchaseHistoryParams extends Equatable {
  final String page;
  final String limit;
  final String search;

  const GetPurchaseHistoryParams({
    required this.page,
    required this.limit,
    required this.search
  });

  Map<String, dynamic> toJson() =>
      {"page": page, "limit": limit, "search": search};

  @override
  // TODO: implement props
  List<Object?> get props =>  [page, limit, search];
}