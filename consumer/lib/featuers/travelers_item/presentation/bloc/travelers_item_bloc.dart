import 'dart:io';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tmo/core/error/failures.dart';
import 'package:tmo/featuers/travelers_item/domain/usecases/remove_connection_attachment_usercases.dart';
import 'package:tmo/featuers/travelers_item/domain/usecases/get_connected_travelers_usecases.dart';
import 'package:tmo/featuers/travelers_item/domain/usecases/update_travelers_usecases.dart';
import 'package:tmo/featuers/travelers_item/presentation/bloc/travelers_item_event.dart';
import 'package:tmo/featuers/travelers_item/presentation/bloc/travelers_item_state.dart';

import '../../data/models/connected_user/ConnectedTravelerDataItems.dart';

class TravelersItemBloc extends Bloc<TravelersItemEvent, TravelersItemState> {
  bool isGrid = true;
  final AddTravelersItemUsecase addTravelersItemUsecase;
  final RemoveConnectionTravelersItemUsecase
      removeConnectionTravelersItemUsecase;
  final GetConnectedTravelersUsecases _connectedTravelersUsecases;

  String? editItem;
  int pageSize = 10;
  String search = "";
  int totalPage = 1;
  int currentPage = 1;

  TravelersItemBloc(
      this.addTravelersItemUsecase,
      this.removeConnectionTravelersItemUsecase,
      this._connectedTravelersUsecases)
      : super(TravelersItemInitial()) {
    on<UpdateFilesEvent>(onUpdateTravelersItem);
    on<RemoveConnectionEvent>(onRemoveConnectionTravelersItem);
    on<GetConnectedTravelerEvent>(getConnectedTravelersItem);
    on<AddFileEvent>((event, emit) {
      emit(
          TravelersItemUpdated(isGrid: isGrid, selectedFiles: [event.newFile]));
    });

    on<RemoveFileEvent>((event, emit) {});
    on<ToggleViewEvent>((event, emit) {
      emit(TravelersItemUpdated(isGrid: isGrid, selectedFiles: []));
    });
  }
  onUpdateTravelersItem(
      UpdateFilesEvent event, Emitter<TravelersItemState> emit) async {
    try {
      emit(TravelersItemLoading());
      final result = await addTravelersItemUsecase(
          AddTravelersItemParams(colleactionId: 0));
      result.fold(
        (failure) => emit(TravelersItemFailure(
          failure,
        )),
        (user) => emit(AddTravelersItemSuccess(addTravelersItemResponse: user)),
      );
    } catch (e) {
      print("error  ${e.toString()}");
      emit(TravelersItemFailure(
          ExceptionFailure("Something went wrong. Please try again.")));
    }
  }

  getConnectedTravelersItem(
      GetConnectedTravelerEvent event, Emitter<TravelersItemState> emit) async {
    try {
      emit(TravelersItemLoading());
      final result = await _connectedTravelersUsecases(GetConnectionParam(
          page: currentPage.toString(),
          limit: pageSize.toString(),
          search: search));
      result.fold(
        (failure) => emit(TravelersItemFailure(
          failure,
        )),
        (user) {
          emit(GetConnectedTravelersSuccess(
              connectedTravelersItemResponse: user.data!.items!));
          totalPage = user.data?.meta?.totalPages ?? 0;
          currentPage = user.data?.meta?.currentPage ?? 0;
        },
      );
    } catch (e) {
      print("error  ${e.toString()}");
      emit(TravelersItemFailure(
          ExceptionFailure("Something went wrong. Please try again.")));
    }
  }

  onRemoveConnectionTravelersItem(
      RemoveConnectionEvent event, Emitter<TravelersItemState> emit) async {
    try {
      emit(TravelersItemLoading());
      final result = await removeConnectionTravelersItemUsecase(
          RemoveConnectionTravelersItemParams(connectionId: event.removeId));
      result.fold(
        (failure) => emit(TravelersItemFailure(
          failure,
        )),
        (user) => emit(RemoveConnectionSuccess(userConnectionData: user)),
      );
    } catch (e) {
      print("error  ${e.toString()}");
      emit(MediaFailure(
          ExceptionFailure("Something went wrong. Please try again.")));
    }
  }
}
