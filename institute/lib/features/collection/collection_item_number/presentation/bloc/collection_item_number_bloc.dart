import 'package:bloc/bloc.dart';
import 'package:flutter/cupertino.dart';
import '../../../../../core/constant/strings.dart';
import '../../../../../core/error/failures.dart';
part 'collection_item_number_event.dart';
part 'collection_item_number_state.dart';

class CollectionItemNumberBloc
    extends Bloc<CollectionItemNumberEvent, CollectionItemNumberState> {
  String? selectedItem;
  List<String> itemNumberList = [];

  CollectionItemNumberBloc() : super(CollectionItemNumberInitial()) {
    on<GetItemNumberListDataEvent>(_onGetItemNumber);
    on<IncreaseIndexEvent>((event, emit) {
      emit(IncreaseIndexSuccessStete());

      // on<CreateItemNumberEvent>(_onCreateItemNumber);
    });
  }

  // void _onCreateItemNumber(CreateItemNumberEvent event,
  //     Emitter<CollectionItemNumberState> emit) async {
  //   emit(ItemNumberListFail(ExceptionFailure(unKnowErrorMessage)));
  // }

  void _onGetItemNumber(GetItemNumberListDataEvent event,
      Emitter<CollectionItemNumberState> emit) async {
    emit(ItemNumberListFail(ExceptionFailure(unKnowErrorMessage)));
  }
}
