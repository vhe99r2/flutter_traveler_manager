import 'package:bloc/bloc.dart';
import 'package:flutter/cupertino.dart';
import 'package:tmo_institution/features/collection/collection_item_type/data/models/CollectionItemTypeListDataItem.dart';
import 'package:tmo_institution/features/collection/collection_item_type/domain/use_cases/create_collection_item_type_usecase.dart';
import 'package:tmo_institution/features/collection/collection_item_type/domain/use_cases/get_collection_item_type_list_usecase.dart';
import 'package:tmo_institution/features/collection/collection_owner/domain/use_cases/get_collection_owner_usecase.dart';
import '../../../../../core/constant/strings.dart';
import '../../../../../core/error/failures.dart';
part 'collection_item_type_event.dart';
part 'collection_item_type_state.dart';

class CollectionItemTypeBloc
    extends Bloc<CollectionItemTypeEvent, CollectionItemTypeState> {
  final GetCollectionItemTypeListUsecase _getCollectionItemTypeListUsecase;
  final CreateCollectionItemTypeUseCase _collectionItemTypeUseCase;
  int pageSize = 10;
  String search = "";
  int totalPage = 1;
  int currentPage = 1;
  CollectionItemTypeListDataItem? selectedItem;

  CollectionItemTypeBloc(
      this._getCollectionItemTypeListUsecase, this._collectionItemTypeUseCase)
      : super(CollectionItemTypeInitial()) {
    on<GetItemTypeListDataEvent>(_onGetItemType);
    on<CreateItemTypeEvent>(_onCreateItemType);
  }

  void _onCreateItemType(
      CreateItemTypeEvent event, Emitter<CollectionItemTypeState> emit) async {
    try {
      emit(ItemTypeListLoading());
      final result = await _collectionItemTypeUseCase(event.params);
      result.fold(
        (failure) => emit(ItemTypeListFail(failure)),
        (user) {
          emit(CreateItemTypeSuccess(user.data!));
        },
      );
    } catch (e) {
      debugPrint(e.toString());
      emit(ItemTypeListFail(ExceptionFailure(unKnowErrorMessage)));
    }
  }

  void _onGetItemType(GetItemTypeListDataEvent event,
      Emitter<CollectionItemTypeState> emit) async {
    try {
      emit(ItemTypeListLoading());
      final result = await _getCollectionItemTypeListUsecase(
          CollectionCommonListParams(
              pageSize: pageSize, page: currentPage, search: search));
      result.fold(
        (failure) => emit(ItemTypeListFail(failure)),
        (user) {
          emit(ItemTypeListSuccess(user.data!.items!));
          totalPage = user.data!.meta!.totalPages ?? 0;
          currentPage = user.data!.meta?.currentPage ?? 0;
        },
      );
    } catch (e) {
      debugPrint(e.toString());
      emit(ItemTypeListFail(ExceptionFailure(unKnowErrorMessage)));
    }
  }
}
