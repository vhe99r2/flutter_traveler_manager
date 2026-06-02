import 'package:bloc/bloc.dart';
import 'package:tmo_institution/features/collection/source/collelction_source_entity/data/models/SourceEntityDataItems.dart';
import 'package:tmo_institution/features/collection/source/collelction_source_entity/domain/use_cases/create_source_entity_usecase.dart';
import 'package:tmo_institution/features/collection/source/collelction_source_entity/domain/use_cases/delete_source_entity_usecase.dart';
import 'package:tmo_institution/features/collection/source/collelction_source_entity/domain/use_cases/get_source_entity_list_usecase.dart';
import 'package:tmo_institution/features/collection/source/collelction_source_entity/domain/use_cases/update_source_entity_usecase%20copy.dart';
import 'package:tmo_institution/features/collection/source/collelction_source_entity/presentation/bloc/source_entity_event.dart';
import 'package:tmo_institution/features/collection/source/collelction_source_entity/presentation/bloc/source_entity_state.dart';

import '../../../../../../core/error/failures.dart';

class SourceEntityBloc extends Bloc<SourceEntityEvent, SourceEntityState> {
  final GetSourceEntityListUsecase _getSourceEntityListUsecase;
  final CreateSourceEntityUsecase _createSourceEntityUsecase;
  final UpdateSourceEntityUsecase _updateSourceEntityUsecase;
  final DeleteSourceEntityUsecase _deleteSourceEntityUsecase;

  String title = "";
  int pageSize = 10;
  String search = "";
  int totalPage = 1;
  int currentPage = 1;
  SourceEntityDataItems? selectedItem;

  SourceEntityBloc(
      this._getSourceEntityListUsecase,
      this._createSourceEntityUsecase,
      this._updateSourceEntityUsecase,
      this._deleteSourceEntityUsecase)
      : super(SourceEntityInitial()) {
    on<GetSourceEntityListDataEvent>((event, emit) async {
      try {
        emit(SourceEntityListLoading());
        final result = await _getSourceEntityListUsecase(SourceEntityListParams(
            page: currentPage, pageSize: pageSize, search: search));
        result.fold(
          (failure) => emit(SourceEntityFail(failure)),
          (user) {
            emit(SourceEntityListSuccess(user.data!.items!));
            totalPage = user.data!.meta?.totalPages ?? 0;
            currentPage = user.data!.meta?.currentPage ?? 0;
          },
        );
      } catch (e) {
        emit(SourceEntityFail(
            ExceptionFailure("Something went wrong. Please try again.")));
      }
    });

    on<CreateSourceEntityEvent>((event, emit) async {
      try {
        emit(SourceEntityListLoading());
        final result = await _createSourceEntityUsecase(event.params);
        result.fold(
          (failure) => emit(SourceEntityFail(failure)),
          (user) {
            emit(CreateSourceEntitySuccess(user));
          },
        );
      } catch (e) {
        emit(SourceEntityFail(
            ExceptionFailure("Something went wrong. Please try again.")));
      }
    });
    on<UpdateSourceEntityEvent>((event, emit) async {
      try {
        emit(SourceEntityListLoading());
        final result = await _updateSourceEntityUsecase(
            UpdateSourceEntityParams(
                updateId: event.updateId, updatedData: event.params));
        result.fold(
          (failure) => emit(SourceEntityFail(failure)),
          (user) {
            emit(UpdateSourceEntitySuccess(user.data, event.updateId));
          },
        );
      } catch (e) {
        emit(SourceEntityFail(
            ExceptionFailure("Something went wrong. Please try again.")));
      }
    });
    on<DeleteSourceEntityEvent>((event, emit) async {
      try {
        emit(SourceEntityListLoading());
        final result = await _deleteSourceEntityUsecase(
            DeleteSourceEntityParams(deleteId: event.deleteId));
        result.fold(
          (failure) => emit(SourceEntityFail(failure)),
          (user) {
            emit(DeleteSourceEntitySuccess(event.deleteId));
          },
        );
      } catch (e) {
        emit(SourceEntityFail(
            ExceptionFailure("Something went wrong. Please try again.")));
      }
    });
  }
}
