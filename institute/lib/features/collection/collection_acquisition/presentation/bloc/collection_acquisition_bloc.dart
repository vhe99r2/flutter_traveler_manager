import 'package:bloc/bloc.dart';
import 'package:flutter/cupertino.dart';
import 'package:tmo_institution/features/collection/collection_acquisition/data/models/CollectionAcquisitionDataItems.dart';
import 'package:tmo_institution/features/collection/collection_acquisition/domain/use_cases/delete_acquisition_usecase.dart';
import 'package:tmo_institution/features/collection/collection_acquisition/domain/use_cases/update_acquisition_usecase.dart';
import 'package:tmo_institution/features/collection/collection_acquisition/presentation/bloc/collection_acquisition_event.dart';
import 'package:tmo_institution/features/collection/collection_acquisition/presentation/bloc/collection_acquisition_state.dart';
import 'package:tmo_institution/features/collection/collection_owner/domain/use_cases/get_collection_owner_usecase.dart';
import '../../../../../core/constant/strings.dart';
import '../../../../../core/error/failures.dart';
import '../../domain/use_cases/get_collection_acquisition_usecase.dart';
import 'package:tmo_institution/features/collection/collection_acquisition/domain/use_cases/create_collection_acquisition_usecase.dart';

class CollectionAcquisitionBloc
    extends Bloc<CollectionAcquisitionEvent, CollectionAcquisitionState> {
  final GetCollectionAcquisitionUsecase _collectionAcquisitionUsecase;
  final CreateCollectionAcquisitionUsecase _createCollectionAcquisitionUsecase;
  final UpdateAcquisitionUsecase _updateAcquisitionUsecase;
  final DeleteAcquisitionUsecase _deleteAcquisitionUsecase;

  int pageSize = 10;
  String search = "";
  int totalPage = 1;
  int currentPage = 1;
  CollectionAcquisitionDataItems? selectedItem;

  CollectionAcquisitionBloc(
      this._collectionAcquisitionUsecase,
      this._createCollectionAcquisitionUsecase,
      this._updateAcquisitionUsecase,
      this._deleteAcquisitionUsecase)
      : super(CollectionAcquisitionInitial()) {
    on<CollectionAcquisitionGetDataEvent>((event, emit) async {
      try {
        emit(CollectionAcquisitionLoading());
        final result = await _collectionAcquisitionUsecase(
            CollectionCommonListParams(
                pageSize: pageSize, page: currentPage, search: search));
        result.fold(
          (failure) => emit(CollectionAcquisitionFail(failure)),
          (user) {
            emit(CollectionAcquisitionSuccess(user.data!.items!));
            totalPage = user.data!.meta?.totalPages ?? 0;
            currentPage = user.data!.meta?.currentPage ?? 0;
          },
        );
      } catch (e) {
        emit(CollectionAcquisitionFail(
            ExceptionFailure("Something went wrong. Please try again.")));
      }
    });
    on<CreateCollectionAcquisitionEvent>(_onCreateCollectionAcquisition);
    on<UpdateCollectionAcquisitionEvent>((event, emit) async {
      try {
        emit(CollectionAcquisitionLoading());
        final result = await _updateAcquisitionUsecase(UpdateAcquisitionParams(
            updateId: event.updateId, updatedData: event.params));
        result.fold(
          (failure) => emit(CollectionAcquisitionFail(failure)),
          (user) {
            emit(
                UpadteCollectionAcquisitionSuccess(user.data!, event.updateId));
          },
        );
      } catch (e) {
        emit(CollectionAcquisitionFail(
            ExceptionFailure("Something went wrong. Please try again.")));
      }
    });
    on<DeleteCollectionAcquisitionEvent>((event, emit) async {
      try {
        emit(CollectionAcquisitionLoading());
        final result = await _deleteAcquisitionUsecase(
            DeleteAcquisitionParams(deleteId: event.deleteId));
        result.fold(
          (failure) => emit(CollectionAcquisitionFail(failure)),
          (user) {
            emit(DeleteCollectionAcquisitionSuccess(event.deleteId));
          },
        );
      } catch (e) {
        emit(CollectionAcquisitionFail(
            ExceptionFailure("Something went wrong. Please try again.")));
      }
    });
  }

  void _onCreateCollectionAcquisition(CreateCollectionAcquisitionEvent event,
      Emitter<CollectionAcquisitionState> emit) async {
    try {
      emit(CollectionAcquisitionLoading());
      final result = await _createCollectionAcquisitionUsecase(event.params);
      result.fold(
        (failure) => emit(CollectionAcquisitionFail(failure)),
        (user) {
          emit(CreateCollectionAcquisitionSuccess(user.data!));
        },
      );
    } catch (e) {
      debugPrint(e.toString());
      emit(CollectionAcquisitionFail(ExceptionFailure(unKnowErrorMessage)));
    }
  }
}
