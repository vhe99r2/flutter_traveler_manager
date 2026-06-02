import 'package:bloc/bloc.dart';
import 'package:flutter/cupertino.dart';
import 'package:tmo_institution/features/collection/collection_movement_history/domain/use_cases/delete_collection_movement_history_usecase.dart';
import 'package:tmo_institution/features/collection/collection_movement_history/domain/use_cases/update_collection_movement_history_usecase.dart';
import 'package:tmo_institution/features/collection/collection_movement_history/presentation/bloc/collection_movement_history_event.dart';
import 'package:tmo_institution/features/collection/collection_movement_history/presentation/bloc/collection_movement_history_state.dart';

import '../../../../../core/constant/strings.dart';
import '../../../../../core/error/failures.dart';
import '../../domain/use_cases/create_collection_movement_history_usecase.dart';
import '../../domain/use_cases/get_collection_collection_movement_history_usecase.dart';

class CollectionMovementHistoryBloc extends Bloc<CollectionMovementHistoryEvent,
    CollectionMovementHistoryState> {
  final GetCollectionMovementHistoryUsecase _collectionMovementHistoryUsecase;
  final CreateCollectionMovementHistoryUsecase
      _createCollectionMovementHistoryUsecase;
  final UpdateMovementHistoryUsecase _updateMovementHistoryUsecase;
  final DeleteMovementHistoryUsecase _deleteMovementHistoryUsecase;

  int pageSize = 10;
  String search = "";
  int totalPage = 1;
  int currentPage = 1;
  String? mainImage =
      ""; //https://fastly.picsum.photos/id/866/200/300.jpg?hmac=rcadCENKh4rD6MAp6V_ma-AyWv641M4iiOpe1RyFHeI
  int? collectionId;
  int? childCollectionId;

  CollectionMovementHistoryBloc(
      this._collectionMovementHistoryUsecase,
      this._createCollectionMovementHistoryUsecase,
      this._updateMovementHistoryUsecase,
      this._deleteMovementHistoryUsecase)
      : super(CollectionMovementHistoryInitial()) {
    on<CollectionMovementHistoryGetDataEvent>((event, emit) async {
      try {
        emit(CollectionMovementHistoryLoading());
        print("collection id-----${collectionId}  ${childCollectionId}");
        final result = await _collectionMovementHistoryUsecase(
            GetCollectionMovementHistoryParams(
                collectionId: collectionId,
                childCollectionId: childCollectionId));
        result.fold(
          (failure) => emit(CollectionMovementHistoryFail(failure)),
          (user) {
            emit(CollectionMovementHistorySuccess(user.data!));
          },
        );
      } catch (e) {
        emit(CollectionMovementHistoryFail(
            ExceptionFailure("Something went wrong. Please try again.")));
      }
    });
    on<CreateCollectionMovementHistoryEvent>(
        _onCreateCollectionMovementHistory);
    on<UpdateCollectionMovementHistoryEvent>((event, emit) async {
      try {
        emit(CollectionMovementHistoryLoading());
        final result = await _updateMovementHistoryUsecase(
            UpdateMovementHistoryParams(
                updateId: event.updateId, updatedData: event.params));
        result.fold(
          (failure) => emit(CollectionMovementHistoryFail(failure)),
          (user) {
            emit(UpadteCollectionMovementHistorySuccess(
                user.data!, event.updateId));
          },
        );
      } catch (e) {
        emit(CollectionMovementHistoryFail(
            ExceptionFailure("Something went wrong. Please try again.")));
      }
    });
    on<DeleteCollectionMovementHistoryEvent>((event, emit) async {
      try {
        emit(CollectionMovementHistoryLoading());
        final result = await _deleteMovementHistoryUsecase(
            DeleteMovementHistoryParams(deleteId: event.deleteId));
        result.fold(
          (failure) => emit(CollectionMovementHistoryFail(failure)),
          (user) {
            emit(DeleteCollectionMovementHistorySuccess(event.deleteId));
          },
        );
      } catch (e) {
        emit(CollectionMovementHistoryFail(
            ExceptionFailure("Something went wrong. Please try again.")));
      }
    });
  }

  void _onCreateCollectionMovementHistory(
      CreateCollectionMovementHistoryEvent event,
      Emitter<CollectionMovementHistoryState> emit) async {
    try {
      emit(CollectionMovementHistoryLoading());
      final result =
          await _createCollectionMovementHistoryUsecase(event.params);
      result.fold(
        (failure) => emit(CollectionMovementHistoryFail(failure)),
        (user) {
          emit(CreateCollectionMovementHistorySuccess(user.data!));
        },
      );
    } catch (e) {
      debugPrint(e.toString());
      emit(CollectionMovementHistoryFail(ExceptionFailure(unKnowErrorMessage)));
    }
  }
}
