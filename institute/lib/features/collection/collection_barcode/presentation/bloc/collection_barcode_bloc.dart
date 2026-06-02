import 'package:bloc/bloc.dart';
import 'package:flutter/cupertino.dart';
import 'package:tmo_institution/core/usecases/usecase.dart';
import 'package:tmo_institution/features/collection/collection_barcode/domain/use_cases/create_collection_barcode_usecase.dart';
import 'package:tmo_institution/features/collection/collection_barcode/domain/use_cases/get_collection_barcode_list_usecase.dart';
import 'package:tmo_institution/features/collection/collection_barcode/presentation/bloc/collection_barcode_event.dart';
import 'package:tmo_institution/features/collection/collection_barcode/presentation/bloc/collection_barcode_state.dart';
import 'package:tmo_institution/features/collection/collection_owner/domain/use_cases/get_collection_owner_usecase.dart';
import '../../../../../core/constant/strings.dart';
import '../../../../../core/error/failures.dart';
import '../../data/models/CreateBarcodeData.dart';

class CollectionBarcodeBloc
    extends Bloc<CollectionBarcodeEvent, CollectionBarcodeState> {
  final GetCollectionBarcodeListUsecase _getCollectionBarcodeListUsecase;
  final CreateCollectionBarcodeUseCase _collectionBarcodeUseCase;
  int pageSize = 10;
  String search = "";
  int totalPage = 1;
  int currentPage = 1;
  CreateBarcodeData? createBarcodeData;
  CollectionBarcodeBloc(
      this._getCollectionBarcodeListUsecase, this._collectionBarcodeUseCase)
      : super(CollectionBarcodeInitial()) {
    on<GetBarcodeListDataEvent>(_onGetBarcode);
    on<CreateBarcodeEvent>(_onCreateBarcode);
    on<DeleteBarcodeEvent>(_onDeleteBarcode);
  }

  void _onCreateBarcode(
      CreateBarcodeEvent event, Emitter<CollectionBarcodeState> emit) async {
    try {
      emit(BarcodeListLoading());
      final result = await _collectionBarcodeUseCase(NoParams());
      result.fold(
        (failure) => emit(BarcodeListFail(failure)),
        (user) {
          emit(CreateBarcodeSuccess(user));
        },
      );
    } catch (e) {
      debugPrint(e.toString());
      emit(BarcodeListFail(ExceptionFailure(unKnowErrorMessage)));
    }
  }

  void _onGetBarcode(GetBarcodeListDataEvent event,
      Emitter<CollectionBarcodeState> emit) async {
    try {
      emit(BarcodeListLoading());
      final result = await _getCollectionBarcodeListUsecase(
          CollectionCommonListParams(
              pageSize: pageSize, page: currentPage, search: search));
      result.fold(
        (failure) => emit(BarcodeListFail(failure)),
        (user) {
          emit(BarcodeListSuccess(user));
        },
      );
    } catch (e) {
      debugPrint(e.toString());
      emit(BarcodeListFail(ExceptionFailure(unKnowErrorMessage)));
    }
  }

  void _onDeleteBarcode(
      DeleteBarcodeEvent event, Emitter<CollectionBarcodeState> emit) async {
    try {
      emit(DeleteBarcode());
    } catch (e) {
      debugPrint(e.toString());
      emit(BarcodeListFail(ExceptionFailure(unKnowErrorMessage)));
    }
  }
}
