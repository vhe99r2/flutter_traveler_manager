import 'package:dartz/dartz.dart';
import 'package:tmo/featuers/purachase_history/data/model/purchase_history_response.dart';
import '../../../../core/error/failures.dart';
import '../use_case/get_purchase_history_usecase.dart';

abstract class PurchaseHistoryRepository{

  Future<Either<Failure, PurchaseHistoryResponse>> getPurchaseHistoryList(GetPurchaseHistoryParams prams);
 }