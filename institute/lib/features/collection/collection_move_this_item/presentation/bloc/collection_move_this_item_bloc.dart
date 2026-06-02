import 'package:bloc/bloc.dart';
import 'package:flutter/cupertino.dart';
import 'package:tmo_institution/features/collection/collection_move_this_item/data/models/CollectionMoveThisItemDataItems.dart';
import 'package:tmo_institution/features/collection/collection_move_this_item/domain/use_cases/delete_collection_move_this_item_usecase.dart';
import 'package:tmo_institution/features/collection/collection_move_this_item/domain/use_cases/update_collection_move_this_item_usecase.dart';
import 'package:tmo_institution/features/collection/collection_move_this_item/presentation/bloc/collection_move_this_item_event.dart';
import 'package:tmo_institution/features/collection/collection_move_this_item/presentation/bloc/collection_move_this_item_state.dart';
import 'package:tmo_institution/features/collection/source/collelction_source_entity/data/models/SourceEntityDataItems.dart';
import 'package:tmo_institution/features/collection/source/collelction_source_entity/domain/use_cases/get_source_entity_list_usecase.dart';
import '../../../../../core/constant/strings.dart';
import '../../../../../core/error/failures.dart';
import '../../../collection_location/data/models/CollectionLocationItems.dart';
import '../../../collection_location/domain/usecases/get_location_list_usecase.dart';
import '../../../source/collelction_source/data/models/SourceDataItems.dart';
import '../../../source/collelction_source_contact/data/models/SourceContactDataItems.dart';
import '../../../source/collelction_source_entity/domain/use_cases/create_source_entity_usecase.dart';
import '../../../source/collelction_source_entity/domain/use_cases/update_source_entity_usecase copy.dart';
import '../../domain/use_cases/get_collection_collection_move_source_usecase.dart';
import '../../domain/use_cases/get_collection_collection_move_item_usecase.dart';

class CollectionMoveThisItemBloc
    extends Bloc<CollectionMoveThisItemEvent, CollectionMoveThisItemState> {
  final GetCollectionMoveThisItemUsecase _collectionMoveThisItemUsecase;
  final GetCollectionMoveThisSourceUsecase _getCollectionMoveThisSourceUsecase;
  final UpdateMoveThisItemUsecase _updateMoveThisItemUsecase;
  final DeleteMoveThisItemUsecase _deleteMoveThisItemUsecase;
  final CreateSourceEntityUsecase _createSourceEntityUsecase;
  final UpdateSourceEntityUsecase _updateSourceEntityUsecase;
  final GetLocationListUsecase _locationListUsecase;

  String inOut = "";
  CollectionMoveThisItemDataItems? selectedInOut;
  SourceDataItems? selectedSource;
  SourceEntityDataItems? selectedEntityItem;
  SourceContactDataItems? selectedContactItem;
  CollectionLocationItems? selectedLocationItem;

  int pageSize = 10;
  String search = "";
  int totalPage = 1;
  int currentPage = 1;

  CollectionMoveThisItemBloc(
      this._collectionMoveThisItemUsecase,
      this._getCollectionMoveThisSourceUsecase,
      this._updateMoveThisItemUsecase,
      this._deleteMoveThisItemUsecase,
      this._createSourceEntityUsecase,
      this._updateSourceEntityUsecase,
      this._locationListUsecase)
      : super(CollectionMoveThisItemInitial()) {
    on<CollectionMoveThisItemGetDataEvent>((event, emit) async {
      try {
        emit(CollectionMoveThisItemLoading());
        final result = await _collectionMoveThisItemUsecase(
            CollectionMoveThisItemStatusParams(statusType: inOut));
        result.fold(
          (failure) => emit(CollectionMoveThisItemFail(failure)),
          (user) {
            emit(CollectionMoveThisItemSuccess(user.data!));
          },
        );
      } catch (e) {
        emit(CollectionMoveThisItemFail(
            ExceptionFailure("Something went wrong. Please try again.")));
      }
    });
    on<GetcollectionMoveThisItemSourceEntityListDataEvent>(
        _onGetCollectionMoveThisSourceUsecase);
    on<UpdateCollectionMoveThisItemEvent>((event, emit) async {
      try {
        emit(CollectionMoveThisItemLoading());
        final result = await _updateMoveThisItemUsecase(
            UpdateMoveThisItemParams(
                updateId: event.updateId, updatedData: event.params));
        result.fold(
          (failure) => emit(CollectionMoveThisItemFail(failure)),
          (user) {
            emit(UpadteCollectionMoveThisItemSuccess(
                user.data!, event.updateId));
          },
        );
      } catch (e) {
        emit(CollectionMoveThisItemFail(
            ExceptionFailure("Something went wrong. Please try again.")));
      }
    });
    on<DeleteCollectionMoveThisItemEvent>((event, emit) async {
      try {
        emit(CollectionMoveThisItemLoading());
        final result = await _deleteMoveThisItemUsecase(
            DeleteMoveThisItemParams(deleteId: event.deleteId));
        result.fold(
          (failure) => emit(CollectionMoveThisItemFail(failure)),
          (user) {
            emit(DeleteCollectionMoveThisItemSuccess(event.deleteId));
          },
        );
      } catch (e) {
        emit(CollectionMoveThisItemFail(
            ExceptionFailure("Something went wrong. Please try again.")));
      }
    });

    on<CreateEntityEvent>((event, emit) async {
      try {
        emit(CollectionMoveThisItemLoading());
        final result = await _createSourceEntityUsecase(event.params);
        result.fold(
              (failure) => emit(CollectionMoveThisItemFail(failure)),
              (user) {
            emit(CreateEntitySuccess(user));
          },
        );
      } catch (e) {
        emit(CollectionMoveThisItemFail(
            ExceptionFailure("Something went wrong. Please try again.")));
      }
    });
    on<UpdateEntityEvent>((event, emit) async {
      try {
        emit(CollectionMoveThisItemLoading());
        final result = await _updateSourceEntityUsecase(
            UpdateSourceEntityParams(
                updateId: event.updateId, updatedData: event.params));
        result.fold(
              (failure) => emit(CollectionMoveThisItemFail(failure)),
              (user) {
            emit(UpdateEntitySuccess(user.data, event.updateId));
          },
        );
      } catch (e) {
        emit(CollectionMoveThisItemFail(
            ExceptionFailure("Something went wrong. Please try again.")));
      }
    });

    on<CollectionMoveThisLocationDataEvent>((event, emit) async{
      try {
        emit(CollectionMoveThisItemLoading());
        final result = await _locationListUsecase(CollectionCommonListParams(
            page: currentPage, pageSize: pageSize, search: search));
        result.fold(
              (failure) => emit(CollectionMoveThisItemFail(failure)),
              (user) {
            emit(CollectionMoveThisLocationListSuccess(user.data!.items!));
          },
        );
      } catch (e) {
        emit(CollectionMoveThisItemFail(
            ExceptionFailure("Something went wrong. Please try again.")));
      }

    });

  }

  void _onGetCollectionMoveThisSourceUsecase(
      GetcollectionMoveThisItemSourceEntityListDataEvent event,
      Emitter<CollectionMoveThisItemState> emit) async {
    try {
      emit(CollectionMoveThisItemLoading());
      final result = await _getCollectionMoveThisSourceUsecase(
          SourceEntityListParams(
              page: currentPage, pageSize: pageSize, search: search));
      result.fold(
        (failure) => emit(CollectionMoveThisItemFail(failure)),
        (user) {
          emit(
              CollectionMoveThisItemSourceEntityListSuccess(user.data!.items!));
          totalPage = user.data!.meta?.totalPages ?? 0;
          currentPage = user.data!.meta?.currentPage ?? 0;
        },
      );
    } catch (e) {
      debugPrint(e.toString());
      emit(CollectionMoveThisItemFail(ExceptionFailure(unKnowErrorMessage)));
    }
  }
}
