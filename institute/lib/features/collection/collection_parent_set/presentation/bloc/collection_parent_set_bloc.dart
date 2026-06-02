import 'package:bloc/bloc.dart';
import 'package:flutter/cupertino.dart';
import 'package:tmo_institution/features/collection/collection_owner/domain/use_cases/get_collection_owner_usecase.dart';
import 'package:tmo_institution/features/collection/collection_parent_set/data/models/CollectionParentSetListDataItem.dart';
import 'package:tmo_institution/features/collection/collection_parent_set/domain/use_cases/create_collection_parent_set_usecase.dart';
import 'package:tmo_institution/features/collection/collection_parent_set/domain/use_cases/get_collection_parent_set_list_usecase.dart';

import '../../../../../core/constant/strings.dart';
import '../../../../../core/error/failures.dart';

part 'collection_parent_set_event.dart';
part 'collection_parent_set_state.dart';

class CollectionParentSetBloc
    extends Bloc<CollectionParentSetEvent, CollectionParentSetState> {
  final GetCollectionParentSetListUsecase _getCollectionParentSetListUsecase;
  final CreateCollectionParentSetUseCase _collectionParentSetUseCase;
  int pageSize = 10;
  String search = "";
  int totalPage = 1;
  int currentPage = 1;
  ParentSetListDataItem? selectedItem;

  CollectionParentSetBloc(
      this._getCollectionParentSetListUsecase, this._collectionParentSetUseCase)
      : super(CollectionParentSetInitial()) {
    on<GetParentSetListDataEvent>(_onGetParentSet);
    on<CreateParentSetEvent>(_onCreateParentSet);
  }

  void _onCreateParentSet(CreateParentSetEvent event,
      Emitter<CollectionParentSetState> emit) async {
    try {
      emit(ParentSetListLoading());
      final result = await _collectionParentSetUseCase(event.params);
      result.fold(
        (failure) => emit(ParentSetListFail(failure)),
        (user) {
          emit(CreateParentSetSuccess(user.data!));
        },
      );
    } catch (e) {
      debugPrint(e.toString());
      emit(ParentSetListFail(ExceptionFailure(unKnowErrorMessage)));
    }
  }

  void _onGetParentSet(GetParentSetListDataEvent event,
      Emitter<CollectionParentSetState> emit) async {
    try {
      emit(ParentSetListLoading());
      final result = await _getCollectionParentSetListUsecase(
          CollectionCommonListParams(
              pageSize: pageSize, page: currentPage, search: search));
      result.fold(
        (failure) => emit(ParentSetListFail(failure)),
        (user) {
          emit(ParentSetListSuccess(user.data!.items!));
          totalPage = user.data!.meta!.totalPages ?? 0;
          currentPage = user.data!.meta?.currentPage ?? 0;
        },
      );
    } catch (e) {
      debugPrint(e.toString());
      emit(ParentSetListFail(ExceptionFailure(unKnowErrorMessage)));
    }
  }
}
