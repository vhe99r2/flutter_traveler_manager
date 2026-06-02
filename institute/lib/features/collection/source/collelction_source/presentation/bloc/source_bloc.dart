import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:tmo_institution/features/collection/source/collelction_source/data/models/SourceDataItems.dart';
import 'package:tmo_institution/features/collection/source/collelction_source/domain/use_cases/delete_source_usecase.dart';
import 'package:tmo_institution/features/collection/source/collelction_source/domain/use_cases/update_source_usecase%20copy.dart';
import 'package:tmo_institution/features/collection/source/collelction_source_contact/data/models/SourceContactDataItems.dart';
import 'package:tmo_institution/features/collection/source/collelction_source_entity/data/models/SourceEntityDataItems.dart';

import '../../../../../../core/error/failures.dart';
import '../../data/models/createSource/Create_source_response.dart';
import '../../domain/use_cases/create_source_usecase.dart';
import '../../domain/use_cases/get_source_list_usecase.dart';

part 'source_event.dart';
part 'source_state.dart';

class SourceBloc extends Bloc<SourceEvent, SourceState> {
  final GetSourceListUsecase _getSourceListUsecase;
  final CreateSourceUsecase _createSourceUsecase;
  final UpdateSourceUsecase _updateSourceUsecase;
  final DeleteSourceUsecase _deleteSourceUsecase;

  String title = "Source";
  int pageSize = 10;
  String search = "";
  int totalPage = 1;
  int currentPage = 1;
  SourceDataItems? selectedItem;
  SourceEntityDataItems? selectedEntityItem;
  SourceContactDataItems? selectedContactItem;

  SourceBloc(this._getSourceListUsecase, this._createSourceUsecase,
      this._updateSourceUsecase, this._deleteSourceUsecase)
      : super(SourceInitial()) {
    on<GetSourceListDataEvent>((event, emit) async {
      try {
        emit(SourceListLoading());
        final result = await _getSourceListUsecase(SourceListParams(
            page: currentPage, pageSize: pageSize, search: search));
        result.fold(
          (failure) => emit(SourceFail(failure)),
          (user) {
            emit(SourceListSuccess(user.data!.items!));
            totalPage = user.data!.meta?.totalPages ?? 0;
            currentPage = user.data!.meta?.currentPage ?? 0;
          },
        );
      } catch (e) {
        emit(SourceFail(
            ExceptionFailure("Something went wrong. Please try again.")));
      }
    });

    on<CreateSourceEvent>((event, emit) async {
      try {
        emit(SourceListLoading());
        final result = await _createSourceUsecase(event.params);
        result.fold(
          (failure) => emit(SourceFail(failure)),
          (user) {
            emit(CreateSourceSuccess(user));
          },
        );
      } catch (e) {
        emit(SourceFail(
            ExceptionFailure("Something went wrong. Please try again.")));
      }
    });
    on<UpdateSourceEvent>((event, emit) async {
      try {
        emit(SourceListLoading());
        final result = await _updateSourceUsecase(UpdateSourceParams(
            updateId: event.updateId, updatedData: event.params));
        result.fold(
          (failure) => emit(SourceFail(failure)),
          (user) {
            emit(UpdateSourceSuccess(user.data, event.updateId));
          },
        );
      } catch (e) {
        emit(SourceFail(
            ExceptionFailure("Something went wrong. Please try again.")));
      }
    });
    on<DeleteSourceEvent>((event, emit) async {
      try {
        emit(SourceListLoading());
        final result = await _deleteSourceUsecase(
            DeleteSourceParams(deleteId: event.deleteId));
        result.fold(
          (failure) => emit(SourceFail(failure)),
          (user) {
            emit(DeleteSourceSuccess(event.deleteId));
          },
        );
      } catch (e) {
        emit(SourceFail(
            ExceptionFailure("Something went wrong. Please try again.")));
      }
    });
  }
}
