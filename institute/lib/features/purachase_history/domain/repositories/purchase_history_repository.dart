import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../data/model/purchase_history_response.dart';
import '../../data/model/subscription/Subcription_purchase_history_response.dart';
import '../use_case/get_purchase_history_usecase.dart';

abstract class PurchaseHistoryRepository{

  Future<Either<Failure, SubcriptionPurchaseHistoryResponse>> getPurchaseHistoryList(GetPurchaseHistoryParams prams);
 }