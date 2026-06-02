import 'package:bloc/bloc.dart';
import 'package:flutter/cupertino.dart';
import 'package:tmo_institution/features/collection/collection_owner/domain/use_cases/get_collection_owner_usecase.dart';
import 'package:tmo_institution/features/collection/collection_sub_collection/domain/use_cases/delete_subcollection_usecase.dart';
import 'package:tmo_institution/features/collection/collection_sub_collection/domain/use_cases/update_subcollection_usecase.dart';
import '../../../../../core/constant/strings.dart';
import '../../../../../core/error/failures.dart';
import '../../data/models/SubCollectionListDataItems.dart';
import '../../domain/use_cases/create_subcollection_usecase.dart';
import '../../domain/use_cases/get_sub_collection_list_usecase.dart';

part 'sub_collection_list_event.dart';
part 'sub_collection_list_state.dart';

class SubCollectionListBloc
    extends Bloc<SubCollectionListEvent, SubCollectionListState> {
  final GetSubCollectionListUsecase _subCollectionListUsecase;
  final CreateSubcollectionUsecase _createSubcollectionUsecase;
  final UpdateSubCollectionUsecase _updateSubCollectionUsecase;
  final DeleteSubCollectionUsecase _deleteSubCollectionUsecase;
  int pageSize = 10;
  String search = "";
  int totalPage = 1;
  int currentPage = 1;
  SubCollectionListDataItems? selectedItem;

  SubCollectionListBloc(
      this._subCollectionListUsecase,
      this._createSubcollectionUsecase,
      this._updateSubCollectionUsecase,
      this._deleteSubCollectionUsecase)
      : super(SubCollectionListInitial()) {
    on<SubCollectionListGetDataEvent>((event, emit) async {
      try {
        emit(SubCollectionListLoading());
        final result = await _subCollectionListUsecase(
            CollectionCommonListParams(
                pageSize: pageSize, page: currentPage, search: search));
        result.fold(
          (failure) => emit(SubCollectionListFail(failure)),
          // (user) => emit(SubCollectionListSuccess(user.data!.items!))
          (user) {
            emit(SubCollectionListSuccess(user.data!.items!));
            totalPage = user.data!.meta?.totalPages ?? 0;
            currentPage = user.data!.meta?.currentPage ?? 0;
          },
        );
      } catch (e) {
        emit(SubCollectionListFail(
            ExceptionFailure("Something went wrong. Please try again.")));
      }
    });
    on<CreateSubCollectionListEvent>(_onCreateSubCollection);
    on<UpdateSubCollectionEvent>((event, emit) async {
      try {
        emit(SubCollectionListLoading());
        final result = await _updateSubCollectionUsecase(event.params);
        result.fold(
          (failure) => emit(SubCollectionListFail(failure)),
          (user) {
            emit(UpdateSubCollectionSuccess(user.data!, event.updateId));
          },
        );
      } catch (e) {
        emit(SubCollectionListFail(
            ExceptionFailure("Something went wrong. Please try again.")));
      }
    });
    on<DeleteSubCollectionEvent>((event, emit) async {
      try {
        emit(SubCollectionListLoading());
        final result = await _deleteSubCollectionUsecase(
            DeleteSubCollectionParams(deleteId: event.deleteId));
        result.fold(
          (failure) => emit(SubCollectionListFail(failure)),
          (user) {
            emit(DeleteSubCollectionSuccess(event.deleteId));
          },
        );
      } catch (e) {
        emit(SubCollectionListFail(
            ExceptionFailure("Something went wrong. Please try again.")));
      }
    });
  }

  void _onCreateSubCollection(CreateSubCollectionListEvent event,
      Emitter<SubCollectionListState> emit) async {
    try {
      emit(SubCollectionListLoading());
      final result = await _createSubcollectionUsecase(event.params);
      result.fold(
        (failure) => emit(SubCollectionListFail(failure)),
        (user) {
          emit(CreateSubCollectionSuccess(user.data!));
        },
      );
    } catch (e) {
      debugPrint(e.toString());
      emit(SubCollectionListFail(ExceptionFailure(unKnowErrorMessage)));
    }
  }
}
