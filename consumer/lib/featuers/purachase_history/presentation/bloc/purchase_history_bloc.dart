import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:tmo/featuers/purachase_history/data/model/purchase_history_items.dart';
import 'package:tmo/featuers/purachase_history/domain/use_case/get_purchase_history_usecase.dart';

part 'purchase_history_event.dart';
part 'purchase_history_state.dart';

class PurchaseHistoryBloc extends Bloc<PurchaseHistoryEvent, PurchaseHistoryState> {
 final  GetPurchaseHistoryUseCase _getPurchaseHistoryUseCase;
 int pageSize = 10;
 String search = "";
 int totalPage = 1;
 int currentPage = 1;

  PurchaseHistoryBloc(this._getPurchaseHistoryUseCase) : super(PurchaseHistoryInitial()) {
    on<GetPurchaseHistoryEvent>(onGetPurchaseHistories);
  }


 void onGetPurchaseHistories(GetPurchaseHistoryEvent event, Emitter<PurchaseHistoryState> emit) async {
   try {
     emit(PurchaseHistoryLoading());
     final result = await _getPurchaseHistoryUseCase(GetPurchaseHistoryParams(page:currentPage.toString(), limit: pageSize.toString(),search: search));
     result.fold(
           (failure) => emit(PurchaseHistoryError(failure.toString())),
           (user){ emit(PurchaseHistoryLoaded(user.data!.items??[]));
       totalPage = user.data!.meta?.totalPages?.toInt() ?? 0;
       currentPage = user.data!.meta?.currentPage?.toInt() ?? 0;
       },
     );
   } catch (e) {
     emit(PurchaseHistoryError(e.toString()));
   }
 }
}
