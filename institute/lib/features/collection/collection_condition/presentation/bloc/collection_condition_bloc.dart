import 'package:bloc/bloc.dart';
import 'package:flutter/cupertino.dart';
import 'package:tmo_institution/features/collection/collection_condition/data/models/ConditionListDataItem.dart';
import 'package:tmo_institution/features/collection/collection_condition/domain/use_cases/create_collection_condition_usecase.dart';
import 'package:tmo_institution/features/collection/collection_condition/domain/use_cases/delete_condition_usecase.dart';
import 'package:tmo_institution/features/collection/collection_condition/domain/use_cases/get_collection_condition_list_usecase.dart';
import 'package:tmo_institution/features/collection/collection_condition/domain/use_cases/update_condition_usecase.dart';
import 'package:tmo_institution/features/collection/collection_owner/domain/use_cases/get_collection_owner_usecase.dart';
import '../../../../../core/constant/strings.dart';
import '../../../../../core/error/failures.dart';
part 'collection_condition_event.dart';
part 'collection_condition_state.dart';

class CollectionConditionBloc
    extends Bloc<CollectionConditionEvent, CollectionConditionState> {
  final GetCollectionConditionListUsecase _getCollectionConditionListUsecase;
  final CreateCollectionConditionUseCase _collectionConditionUseCase;
  final UpdateConditionUsecase _updateCollectionConditionUseCase;
  final DeleteConditionUsecase _deleteCollectionConditionUseCase;
  int pageSize = 10;
  String search = "";
  int totalPage = 1;
  int currentPage = 1;
  ConditionListDataItem? selectedItem;

  CollectionConditionBloc(
      this._getCollectionConditionListUsecase,
      this._collectionConditionUseCase,
      this._updateCollectionConditionUseCase,
      this._deleteCollectionConditionUseCase)
      : super(CollectionConditionInitial()) {
    on<GetConditionListDataEvent>(_onGetCondition);
    on<CreateConditionEvent>(_onCreateCondition);
    on<UpdateConditionEvent>((event, emit) async {
      try {
        emit(ConditionListLoading());
        final result = await _updateCollectionConditionUseCase(
            UpdateConditionParams(
                updateId: event.updateId, updatedData: event.params));
        result.fold(
          (failure) => emit(ConditionListFail(failure)),
          (user) {
            emit(UpdateConditionSuccess(user.data!, event.updateId));
          },
        );
      } catch (e) {
        emit(ConditionListFail(
            ExceptionFailure("Something went wrong. Please try again.")));
      }
    });
    on<DeleteConditionEvent>((event, emit) async {
      try {
        emit(ConditionListLoading());
        final result = await _deleteCollectionConditionUseCase(
            DeleteConditionParams(deleteId: event.deleteId));
        result.fold(
          (failure) => emit(ConditionListFail(failure)),
          (user) {
            emit(DeleteConditionSuccess(event.deleteId));
          },
        );
      } catch (e) {
        emit(ConditionListFail(
            ExceptionFailure("Something went wrong. Please try again.")));
      }
    });
  }

  void _onCreateCondition(CreateConditionEvent event,
      Emitter<CollectionConditionState> emit) async {
    try {
      emit(ConditionListLoading());
      final result = await _collectionConditionUseCase(event.params);
      result.fold(
        (failure) => emit(ConditionListFail(failure)),
        (user) {
          emit(CreateConditionSuccess(user.data!));
        },
      );
    } catch (e) {
      debugPrint(e.toString());
      emit(ConditionListFail(ExceptionFailure(unKnowErrorMessage)));
    }
  }

  void _onGetCondition(GetConditionListDataEvent event,
      Emitter<CollectionConditionState> emit) async {
    try {
      emit(ConditionListLoading());
      final result = await _getCollectionConditionListUsecase(
          CollectionCommonListParams(
              pageSize: pageSize, page: currentPage, search: search));
      result.fold(
        (failure) => emit(ConditionListFail(failure)),
        (user) {
          emit(ConditionListSuccess(user.data!.items!));
          totalPage = user.data!.meta!.totalPages ?? 0;
          currentPage = user.data!.meta?.currentPage ?? 0;
        },
      );
    } catch (e) {
      debugPrint(e.toString());
      emit(ConditionListFail(ExceptionFailure(unKnowErrorMessage)));
    }
  }
}
