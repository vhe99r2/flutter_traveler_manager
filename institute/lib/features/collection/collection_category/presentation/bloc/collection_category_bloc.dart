import 'package:bloc/bloc.dart';
import 'package:flutter/cupertino.dart';
import 'package:tmo_institution/features/collection/collection_category/domain/use_cases/create_collection_category__usecase.dart';
import 'package:tmo_institution/features/collection/collection_category/domain/use_cases/delete_category_usecase.dart';
import 'package:tmo_institution/features/collection/collection_category/domain/use_cases/get_collection_category_list_usecase.dart';
import 'package:tmo_institution/features/collection/collection_category/domain/use_cases/update_category_usecase.dart';
import 'package:tmo_institution/features/collection/collection_owner/domain/use_cases/get_collection_owner_usecase.dart';
import '../../../../../core/constant/strings.dart';
import '../../../../../core/error/failures.dart';
import '../../data/models/createCategory/CreateCategoryData.dart';

part 'collection_category_event.dart';
part 'collection_category_state.dart';

class CollectionCategoryBloc
    extends Bloc<CollectionCategoryEvent, CollectionCategoryState> {
  final GetCollectionCategoryListUsecase _getCollectionCategoryListUsecase;
  final CreateCollectionCategoryUseCase _collectionCategoryUseCase;
  final UpdateCategoryUsecase _updateCollectionCategoryUseCase;
  final DeleteCategoryUsecase _deleteCollectionCategoryUseCase;
  int pageSize = 10;
  String search = "";
  int totalPage = 1;
  int currentPage = 1;
  CreateCategoryData? selectedItem;

  CollectionCategoryBloc(
      this._getCollectionCategoryListUsecase,
      this._collectionCategoryUseCase,
      this._updateCollectionCategoryUseCase,
      this._deleteCollectionCategoryUseCase)
      : super(CollectionCategoryInitial()) {
    on<GetCategoryListDataEvent>(_onGetCategory);
    on<CreateCategoryEvent>(_onCreateCategory);
    on<UpdateCategoryEvent>((event, emit) async {
      try {
        emit(CategoryListLoading());
        final result = await _updateCollectionCategoryUseCase(
            UpdateCategoryParams(
                updateId: event.updateId, updatedData: event.params));
        result.fold(
          (failure) => emit(CategoryListFail(failure)),
          (user) {
            emit(UpadteCategorySuccess(user.data!, event.updateId));
          },
        );
      } catch (e) {
        emit(CategoryListFail(
            ExceptionFailure("Something went wrong. Please try again.")));
      }
    });
    on<DeleteCategoryEvent>((event, emit) async {
      try {
        emit(CategoryListLoading());
        final result = await _deleteCollectionCategoryUseCase(
            DeleteCategoryParams(deleteId: event.deleteId));
        result.fold(
          (failure) => emit(CategoryListFail(failure)),
          (user) {
            emit(DeleteCategorySuccess(event.deleteId));
          },
        );
      } catch (e) {
        emit(CategoryListFail(
            ExceptionFailure("Something went wrong. Please try again.")));
      }
    });
  }

  void _onCreateCategory(
      CreateCategoryEvent event, Emitter<CollectionCategoryState> emit) async {
    try {
      emit(CategoryListLoading());
      final result = await _collectionCategoryUseCase(event.params);
      result.fold(
        (failure) => emit(CategoryListFail(failure)),
        (user) {
          emit(CreateCategorySuccess(user.data!));
        },
      );
    } catch (e) {
      debugPrint(e.toString());
      emit(CategoryListFail(ExceptionFailure(unKnowErrorMessage)));
    }
  }

  void _onGetCategory(GetCategoryListDataEvent event,
      Emitter<CollectionCategoryState> emit) async {
    try {
      emit(CategoryListLoading());
      final result = await _getCollectionCategoryListUsecase(
          CollectionCommonListParams(
              pageSize: pageSize, page: currentPage, search: search));
      result.fold(
        (failure) => emit(CategoryListFail(failure)),
        (user) {
          emit(CategoryListSuccess(user.data!.items!));
          totalPage = user.data!.meta!.totalPages ?? 0;
          currentPage = user.data!.meta?.currentPage ?? 0;
        },
      );
    } catch (e) {
      debugPrint(e.toString());
      emit(CategoryListFail(ExceptionFailure(unKnowErrorMessage)));
    }
  }
}
