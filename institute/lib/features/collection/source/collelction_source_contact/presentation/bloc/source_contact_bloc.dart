import 'package:bloc/bloc.dart';
import 'package:tmo_institution/features/collection/source/collelction_source_contact/data/models/SourceContactDataItems.dart';
import 'package:tmo_institution/features/collection/source/collelction_source_contact/domain/use_cases/create_source_contact_usecase.dart';
import 'package:tmo_institution/features/collection/source/collelction_source_contact/domain/use_cases/delete_source_contact_usecase.dart';
import 'package:tmo_institution/features/collection/source/collelction_source_contact/domain/use_cases/get_source_contact_list_usecase.dart';
import 'package:tmo_institution/features/collection/source/collelction_source_contact/domain/use_cases/update_source_contact_usecase%20copy.dart';
import 'package:tmo_institution/features/collection/source/collelction_source_contact/presentation/bloc/source_contact_event.dart';
import 'package:tmo_institution/features/collection/source/collelction_source_contact/presentation/bloc/source_contact_state.dart';

import '../../../../../../core/error/failures.dart';

class SourceContactBloc extends Bloc<SourceContactEvent, SourceContactState> {
  final GetSourceContactListUsecase _getSourceContactListUsecase;
  final CreateSourceContactUsecase _createSourceContactUsecase;
  final UpdateSourceContactUsecase _updateSourceContactUsecase;
  final DeleteSourceContactUsecase _deleteSourceContactUsecase;

  String title = "";
  int pageSize = 10;
  String search = "";
  int totalPage = 1;
  int currentPage = 1;
  SourceContactDataItems? selectedItem;

  SourceContactBloc(
      this._getSourceContactListUsecase,
      this._createSourceContactUsecase,
      this._updateSourceContactUsecase,
      this._deleteSourceContactUsecase)
      : super(SourceContactInitial()) {
    on<GetSourceContactListDataEvent>((event, emit) async {
      try {
        emit(SourceContactListLoading());
        final result = await _getSourceContactListUsecase(
            SourceContactListParams(
                page: currentPage, pageSize: pageSize, search: search));
        result.fold(
          (failure) => emit(SourceContactFail(failure)),
          (user) {
            emit(SourceContactListSuccess(user.data!.items!));
            totalPage = user.data!.meta?.totalPages ?? 0;
            currentPage = user.data!.meta?.currentPage ?? 0;
          },
        );
      } catch (e) {
        emit(SourceContactFail(
            ExceptionFailure("Something went wrong. Please try again.")));
      }
    });

    on<CreateSourceContactEvent>((event, emit) async {
      try {
        emit(SourceContactListLoading());
        final result = await _createSourceContactUsecase(event.params);
        result.fold(
          (failure) => emit(SourceContactFail(failure)),
          (user) {
            emit(CreateSourceContactSuccess(user));
          },
        );
      } catch (e) {
        emit(SourceContactFail(
            ExceptionFailure("Something went wrong. Please try again.")));
      }
    });
    on<UpdateSourceContactEvent>((event, emit) async {
      try {
        emit(SourceContactListLoading());
        final result = await _updateSourceContactUsecase(
            UpdateSourceContactParams(
                updateId: event.updateId, updatedData: event.params));
        result.fold(
          (failure) => emit(SourceContactFail(failure)),
          (user) {
            emit(UpdateSourceContactSuccess(user.data, event.updateId));
          },
        );
      } catch (e) {
        emit(SourceContactFail(
            ExceptionFailure("Something went wrong. Please try again.")));
      }
    });
    on<DeleteSourceContactEvent>((event, emit) async {
      try {
        emit(SourceContactListLoading());
        final result = await _deleteSourceContactUsecase(
            DeleteSourceContactParams(deleteId: event.deleteId));
        result.fold(
          (failure) => emit(SourceContactFail(failure)),
          (user) {
            emit(DeleteSourceContactSuccess(event.deleteId));
          },
        );
      } catch (e) {
        emit(SourceContactFail(
            ExceptionFailure("Something went wrong. Please try again.")));
      }
    });
  }
}
