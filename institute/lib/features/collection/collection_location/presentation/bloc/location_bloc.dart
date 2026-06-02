import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:tmo_institution/features/collection/collection_location/data/models/CollectionLocationItems.dart';
import 'package:tmo_institution/features/collection/collection_location/domain/usecases/create_location_usecase.dart';
import 'package:tmo_institution/features/collection/collection_location/domain/usecases/delete_source_usecase.dart';
import 'package:tmo_institution/features/collection/collection_location/domain/usecases/update_source_usecase%20copy.dart';

import '../../../../../core/error/failures.dart';
import '../../domain/usecases/get_location_list_usecase.dart';

part 'location_event.dart';
part 'location_state.dart';

class LocationBloc extends Bloc<LocationEvent, LocationState> {
  final GetLocationListUsecase _getLocationListUsecase;
  final CreateCollectionLocationUsecase _createCollectionLocationUsecase;
  final UpdateLocationUsecase _updateLocationListUsecase;
  final DeleteLocationUsecase _deleteCollectionLocationUsecase;

  int pageSize = 10;
  String search = "";
  int totalPage = 1;
  int currentPage = 1;
  CollectionLocationItems? selectedItem;

  LocationBloc(
      this._getLocationListUsecase,
      this._createCollectionLocationUsecase,
      this._updateLocationListUsecase,
      this._deleteCollectionLocationUsecase)
      : super(
          LocationInitialState(),
        ) {
    on<CollectionLocationDataEvent>((event, emit) async {
      try {
        emit(CollectionLocationLoading());
        final result = await _getLocationListUsecase(CollectionCommonListParams(
            page: currentPage, pageSize: pageSize, search: search));
        result.fold(
          (failure) => emit(CollectionLocationFail(failure)),
          (user) {
            emit(CollectionLocationListSuccess(user.data!.items!));
          },
        );
      } catch (e) {
        emit(CollectionLocationFail(
            ExceptionFailure("Something went wrong. Please try again.")));
      }
    });

    on<CreateCollectionLocationEvent>((event, emit) async {
      try {
        emit(CollectionLocationLoading());
        final result = await _createCollectionLocationUsecase(event.params);
        result.fold(
          (failure) => emit(CollectionLocationFail(failure)),
          (user) {
            emit(CreateCollectionLocationSuccess(user.data!));
          },
        );
      } catch (e) {
        emit(CollectionLocationFail(
            ExceptionFailure("Something went wrong. Please try again.")));
      }
    });
    on<UpdateCollectionLocationEvent>((event, emit) async {
      try {
        emit(CollectionLocationLoading());
        final result = await _updateLocationListUsecase(UpdateLocationParams(
            updateId: event.updateId, updatedData: event.params));
        result.fold(
          (failure) => emit(CollectionLocationFail(failure)),
          (user) {
            emit(UpdateCollectionLocationSuccess(user.data!, event.updateId));
          },
        );
      } catch (e) {
        emit(CollectionLocationFail(
            ExceptionFailure("Something went wrong. Please try again.")));
      }
    });
    on<DeleteCollectionLocationEvent>((event, emit) async {
      try {
        emit(CollectionLocationLoading());
        final result = await _deleteCollectionLocationUsecase(
            DeleteLocationParams(deleteId: event.deleteId));
        result.fold(
          (failure) => emit(CollectionLocationFail(failure)),
          (user) {
            emit(DeleteCollectionLocationSuccess(event.deleteId));
          },
        );
      } catch (e) {
        emit(CollectionLocationFail(
            ExceptionFailure("Something went wrong. Please try again.")));
      }
    });
  }
}
