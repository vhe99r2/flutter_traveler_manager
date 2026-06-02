import 'package:bloc/bloc.dart';
import 'package:flutter/cupertino.dart';
import 'package:tmo_institution/features/collection/collection_owner/data/models/CollectionOwnerDataItems.dart';
import 'package:tmo_institution/features/collection/collection_owner/domain/use_cases/delete_owner_usecase.dart';
import 'package:tmo_institution/features/collection/collection_owner/domain/use_cases/update_owner_usecase.dart';

import '../../../../../core/constant/strings.dart';
import '../../../../../core/error/failures.dart';
import '../../domain/use_cases/create_collection_owner_usecase.dart';
import '../../domain/use_cases/get_collection_owner_usecase.dart';

part 'collection_owner_event.dart';
part 'collection_owner_state.dart';

class CollectionOwnerBloc
    extends Bloc<CollectionOwnerEvent, CollectionOwnerState> {
  final GetCollectionOwnerUsecase _collectionOwnerUsecase;
  final CreateCollectionOwnerUsecase _createCollectionOwnerUsecase;
  final UpdateOwnerUsecase _updateOwnerUsecase;
  final DeleteOwnerUsecase _deleteOwnerUsecase;

  int pageSize = 10;
  String search = "";
  int totalPage = 1;
  int currentPage = 1;
  CollectionOwnerDataItems? selectedItem;

  CollectionOwnerBloc(
      this._collectionOwnerUsecase,
      this._createCollectionOwnerUsecase,
      this._updateOwnerUsecase,
      this._deleteOwnerUsecase)
      : super(CollectionOwnerInitial()) {
    on<CollectionOwnerGetDataEvent>((event, emit) async {
      try {
        emit(CollectionOwnerLoading());
        final result = await _collectionOwnerUsecase(CollectionCommonListParams(
            pageSize: pageSize, page: currentPage, search: search));
        result.fold(
          (failure) => emit(CollectionOwnerFail(failure)),
          (user) {
            emit(CollectionOwnerSuccess(user.data!.items!));
            totalPage = user.data!.meta?.totalPages ?? 0;
            currentPage = user.data!.meta?.currentPage ?? 0;
          },
        );
      } catch (e) {
        emit(CollectionOwnerFail(
            ExceptionFailure("Something went wrong. Please try again.")));
      }
    });
    on<CreateCollectionOwnerEvent>(_onCreateCollectionOwner);
    on<UpdateCollectionOwnerEvent>((event, emit) async {
      try {
        emit(CollectionOwnerLoading());
        final result = await _updateOwnerUsecase(UpdateOwnerParams(
            updateId: event.updateId, updatedData: event.params));
        result.fold(
          (failure) => emit(CollectionOwnerFail(failure)),
          (user) {
            emit(UpadteCollectionOwnerSuccess(user.data!, event.updateId));
          },
        );
      } catch (e) {
        emit(CollectionOwnerFail(
            ExceptionFailure("Something went wrong. Please try again.")));
      }
    });
    on<DeleteCollectionOwnerEvent>((event, emit) async {
      try {
        emit(CollectionOwnerLoading());
        final result = await _deleteOwnerUsecase(
            DeleteOwnerParams(deleteId: event.deleteId));
        result.fold(
          (failure) => emit(CollectionOwnerFail(failure)),
          (user) {
            emit(DeleteCollectionOwnerSuccess(event.deleteId));
          },
        );
      } catch (e) {
        emit(CollectionOwnerFail(
            ExceptionFailure("Something went wrong. Please try again.")));
      }
    });
  }

  void _onCreateCollectionOwner(CreateCollectionOwnerEvent event,
      Emitter<CollectionOwnerState> emit) async {
    try {
      emit(CollectionOwnerLoading());
      final result = await _createCollectionOwnerUsecase(event.params);
      result.fold(
        (failure) => emit(CollectionOwnerFail(failure)),
        (user) {
          emit(CreateCollectionOwnerSuccess(user.data!));
        },
      );
    } catch (e) {
      debugPrint(e.toString());
      emit(CollectionOwnerFail(ExceptionFailure(unKnowErrorMessage)));
    }
  }
}
