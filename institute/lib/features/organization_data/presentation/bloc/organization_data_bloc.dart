import 'package:bloc/bloc.dart';
import 'package:flutter/cupertino.dart';
import 'package:tmo_institution/features/organization_data/data/models/Add_in_out_method_response.dart';
import 'package:tmo_institution/features/organization_data/data/models/ExportDataResponse.dart';
import 'package:tmo_institution/features/organization_data/domain/use_cases/add_in_out_method_usecase.dart';
import 'package:tmo_institution/features/organization_data/domain/use_cases/download_file_usecase.dart';
import 'package:tmo_institution/features/organization_data/domain/use_cases/generate_file_usecase.dart';

import '../../../../core/constant/strings.dart';
import '../../../../core/error/failures.dart';
import '../../../collection/collection_move_this_item/data/models/CollectionMoveThisItemDataItems.dart';
import '../../../collection/collection_move_this_item/domain/use_cases/get_collection_collection_move_item_usecase.dart';
import '../../domain/use_cases/delete_in_out_method_usecase.dart';

part 'organization_data_event.dart';
part 'organization_data_state.dart';

class OrganizationDataBloc
    extends Bloc<OrganizationDataEvent, OrganizationDataState> {
  final GenerateFileUseCase _generateFileUseCase;
  final DownloadFileUseCase _downloadFileUseCase;
  final AddInOutMethodUsecase _addInOutMethodUseCase;
  final GetCollectionMoveThisItemUsecase _collectionMoveThisItemUsecase;
  final DeleteInOutMethodUsecase _deleteInOutMethodUsecase;
  int pageSize = 10;
  String search = "";
  int totalPage = 1;
  int currentPage = 1;

  OrganizationDataBloc(this._generateFileUseCase, this._downloadFileUseCase,this._collectionMoveThisItemUsecase,this._addInOutMethodUseCase,this._deleteInOutMethodUsecase)
      : super(OrganizationDataInitial()) {
    on<OrganizationDataEvent>((event, emit) {});

    on<ItemInOutMethodeGetDataEvent>((event, emit) async {
      try {
        emit(OrganizationDataLoading());
        final result = await _collectionMoveThisItemUsecase(
            CollectionMoveThisItemStatusParams(statusType: event.inOut));
        result.fold(
              (failure) => emit(OrganizationDataExportFail(failure)),
              (user) {
            emit(OrganizationItemInOutMethodeSuccess(user.data!));
          },
        );
      } catch (e) {
        emit(OrganizationDataExportFail(
            ExceptionFailure("Something went wrong. Please try again.")));
      }
    });

    on<GenerateFileEvent>((event, emit) async {
      try {
        emit(OrganizationDataLoading());
        final result = await _generateFileUseCase(event.params);
        result.fold(
          (failure) => emit(OrganizationDataExportFail(failure)),
          (user) {
            emit(GenerateFileSuccess(user));
          },
        );
      } catch (e) {
        debugPrint(e.toString());
        emit(OrganizationDataExportFail(ExceptionFailure(unKnowErrorMessage)));
      }
    });
    on<DownloadFileEvent>((event, emit) async {
      try {
        emit(OrganizationDataLoading());
        final result = await _downloadFileUseCase(event.params);
        result.fold(
          (failure) => emit(OrganizationDataExportFail(failure)),
          (user) {
            emit(DownloadFileSuccess(user));
          },
        );
      } catch (e) {
        debugPrint(e.toString());
        emit(OrganizationDataExportFail(ExceptionFailure(unKnowErrorMessage)));
      }
    });

    on<AddItemInOutMethodeDataEvent>((event, emit) async {
      try {
        emit(OrganizationDataLoading());
        final result = await _addInOutMethodUseCase(event.params);
        result.fold(
              (failure) => emit(OrganizationDataExportFail(failure)),
              (user) {
            emit(AddEditMethodSuccess(user));
          },
        );
      } catch (e) {
        debugPrint(e.toString());
        emit(OrganizationDataExportFail(ExceptionFailure(unKnowErrorMessage)));
      }
    });
    on<DeleteItemInOutMethodeDataEvent>((event, emit) async {
      try {
        emit(OrganizationDataLoading());
        final result = await _deleteInOutMethodUsecase(event.id);
        result.fold(
              (failure) => emit(OrganizationDataExportFail(failure)),
              (user) {
            emit(AddEditMethodSuccess(user));
          },
        );
      } catch (e) {
        debugPrint(e.toString());
        emit(OrganizationDataExportFail(ExceptionFailure(unKnowErrorMessage)));
      }
    });
  }
}
