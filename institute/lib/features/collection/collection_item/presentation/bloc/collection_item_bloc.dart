import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:tmo_institution/features/collection/collection_item/domain/usecases/check_plan_access_usecase.dart';
import 'package:tmo_institution/features/collection/collection_item/domain/usecases/delete_collection_list_item_usecase.dart';
import 'package:tmo_institution/features/collection/collection_item/presentation/bloc/collection_item_state.dart';
import 'package:tmo_institution/features/collection/collection_owner/domain/use_cases/get_collection_owner_usecase.dart';
import 'package:tmo_institution/features/collection/collection_sub_collection/data/models/SubCollectionListDataItems.dart';
import 'package:tmo_institution/features/collection/collection_sub_collection/domain/use_cases/create_subcollection_usecase.dart';
import 'package:tmo_institution/features/collection/collection_sub_collection/domain/use_cases/delete_subcollection_usecase.dart';
import 'package:tmo_institution/features/collection/collection_sub_collection/domain/use_cases/get_sub_collection_list_usecase.dart';
import 'package:tmo_institution/features/collection/collection_sub_collection/domain/use_cases/update_subcollection_usecase.dart';
import '../../../../../core/constant/strings.dart';
import '../../../../../core/error/failures.dart';
import '../../domain/usecases/get_collection_list_usecase.dart';

part 'collection_item_event.dart';

class CollectionItemBloc
    extends Bloc<CollectionItemEvent, CollectionItemState> {
  final GetCollectionListUsecase _collectionListUsecase;
  final DeleteCollectionListItemUsecase _deleteCollectionListItemUsecase;
  final GetSubCollectionListUsecase _subCollectionListUsecase;
  final CreateSubcollectionUsecase _createSubcollectionUsecase;
  final UpdateSubCollectionUsecase _updateSubCollectionUsecase;
  final DeleteSubCollectionUsecase _deleteSubCollectionUsecase;
  final CheckPlanAccessUsecase _checkPlanAccessUsecase;

  SubCollectionListDataItems? organizationSubcollection;
  int pageSize = 10;
  String search = "";
  String startDate = "";
  String endData = "";
  String organization = "";
  String sortBy = "";
  String sortOrder = "";
  int totalPage = 1;
  int currentPage = 1;

  CollectionItemBloc(
      this._collectionListUsecase,
      this._deleteCollectionListItemUsecase,
      this._subCollectionListUsecase,
      this._createSubcollectionUsecase,
      this._updateSubCollectionUsecase,
      this._deleteSubCollectionUsecase,
      this._checkPlanAccessUsecase
      )
      : super(CollectionItemInitial()) {
    on<UpdateSubCollectionEvent>((event, emit) async {
      try {
        emit(CollectionItemListLoading());
        final result = await _updateSubCollectionUsecase(event.params);
        result.fold(
          (failure) => emit(CollectionItemListFail(failure)),
          (user) {
            emit(UpdateSubCollectionSuccess(user.data!, event.updateId));
          },
        );
      } catch (e) {
        emit(CollectionItemListFail(
            ExceptionFailure("Something went wrong. Please try again.")));
      }
    });
    on<DeleteSubCollectionEvent>((event, emit) async {
      try {
        emit(CollectionItemListLoading());
        final result = await _deleteSubCollectionUsecase(
            DeleteSubCollectionParams(deleteId: event.deleteId));
        result.fold(
          (failure) => emit(CollectionItemListFail(failure)),
          (user) {
            emit(DeleteSubCollectionSuccess(event.deleteId));
          },
        );
      } catch (e) {
        emit(CollectionItemListFail(
            ExceptionFailure("Something went wrong. Please try again.")));
      }
    });

    on<CheckAccessPlanEvent>((event, emit) async {
      try {
        emit(CollectionItemListLoading());
        final result = await _checkPlanAccessUsecase("CREATE_COLLECTION");
        result.fold(
              (failure) => emit(CollectionItemListFail(failure)),
              (user) {
            emit(CheckAccessPlanSuccess(user.data?.status??false));
          },
        );
      } catch (e) {
        emit(CollectionItemListFail(
            ExceptionFailure("Something went wrong. Please try again.")));
      }

    });
    on<CreateSubCollectionListEvent>(_onCreateSubCollection);
    on<SubCollectionListGetDataEvent>((event, emit) async {
      try {
        emit(CollectionItemListLoading());
        final result = await _subCollectionListUsecase(
            CollectionCommonListParams(
                pageSize: pageSize, page: currentPage, search: search));
        result.fold(
          (failure) => emit(CollectionItemListFail(failure)),
          // (user) => emit(SubCollectionListSuccess(user.data!.items!))
          (user) {
            emit(SubCollectionListSuccess(user.data!.items!));
            totalPage = user.data!.meta?.totalPages ?? 0;
            currentPage = user.data!.meta?.currentPage ?? 0;
          },
        );
      } catch (e) {
        emit(CollectionItemListFail(
            ExceptionFailure("Something went wrong. Please try again.")));
      }
    });
    on<CollectionItemEvent>((event, emit) {});

    on<CollectionListGetDataEvent>((event, emit) async {
      try {
        emit(CollectionItemListLoading());
        final result = await _collectionListUsecase(CollectionListParams(
            organizationSubcollectionId:
                (organizationSubcollection?.id ?? 0).toInt(),
            page: currentPage,
            pageSize: pageSize,
            search: search,
            startDate: startDate,
            endData: endData,
            sortBy: sortBy,
            sortOrder: sortOrder));
        result.fold(
          (failure) => emit(CollectionItemListFail(failure)),
          (user) {
            emit(CollectionItemListSuccess(user.data!.items!));
            totalPage = user.data!.meta?.totalPages ?? 0;
            currentPage = user.data!.meta?.currentPage ?? 0;
          },
        );
      } catch (e) {
        debugPrint(e.toString());
        emit(CollectionItemListFail(ExceptionFailure(unKnowErrorMessage)));
      }
    });

    on<CollectionDeleteDataEvent>((event, emit) async {
      try {
        emit(CollectionItemListLoading());
        final result = await _deleteCollectionListItemUsecase(event.id);
        result.fold(
          (failure) => emit(CollectionItemListFail(failure)),
          (user) {
            emit(DeleteItemListSuccess(user));
          },
        );
      } catch (e) {
        debugPrint(e.toString());
        emit(CollectionItemListFail(ExceptionFailure(unKnowErrorMessage)));
      }
    });
  }
  void _onCreateSubCollection(CreateSubCollectionListEvent event,
      Emitter<CollectionItemState> emit) async {
    try {
      emit(CollectionItemListLoading());
      final result = await _createSubcollectionUsecase(event.params);
      result.fold(
        (failure) => emit(CollectionItemListFail(failure)),
        (user) {
          emit(CreateSubCollectionSuccess(user.data!));
        },
      );
    } catch (e) {
      debugPrint(e.toString());
      emit(CollectionItemListFail(ExceptionFailure(unKnowErrorMessage)));
    }
  }
}
