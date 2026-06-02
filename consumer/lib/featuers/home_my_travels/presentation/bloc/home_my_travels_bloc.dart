import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tmo/core/error/failures.dart';
import 'package:tmo/featuers/home_my_travels/domain/usecases/action_home_my_travels_usercases.dart';
import 'package:tmo/featuers/home_my_travels/domain/usecases/get_home_my_travels_usecases.dart';
import 'package:tmo/featuers/home_my_travels/presentation/bloc/home_my_travels_event.dart';
import 'package:tmo/featuers/home_my_travels/presentation/bloc/home_my_travels_state.dart';

import '../../../explore/domain/use_cases/get_current_location_use_case.dart';

class HomeMyTravelsBloc extends Bloc<HomeMyTravelsEvent, HomeMyTravelsState> {
  bool isGrid = true;
  final GetHomeMyTravelsUsecase getHomeMyTravelsUsecase;
  final ActionHomeMyTravelsUsecase actionHomeMyTravelsUsecase;
  final GetCurrentLocationUseCase _getCurrentLocationUseCase;
  String? editItem;
  int pageSize = 10;

  int totalItem = 1;
  int totalPage = 1;
  int currentPage = 1;

  HomeMyTravelsBloc(
      this.getHomeMyTravelsUsecase, this.actionHomeMyTravelsUsecase,this._getCurrentLocationUseCase)
      : super(HomeMyTravelsInitial()) {
    on<GetHomeMyTravelsEvent>(onGetHomeMyTravels);
    on<ActionEvent>(onActionHomeMyTravels);
    on<AddFileEvent>((event, emit) {
      emit(
          HomeMyTravelsUpdated(isGrid: isGrid, selectedFiles: [event.newFile]));
    });

    on<RemoveFileEvent>((event, emit) {});
    on<UpdateSliderChangeEvent>((event, emit) {
      emit(UpdateSliderChangeState(event.value));
    });
    on<UpdateSelectedItemEvent>((event, emit) {
      emit(UpdateSelectedItemState(event.selectedItem));
    });
    on<AddMarkerListMyTravelEvent>(_onAddMarkersList);
    on<FetchCurrentLocationMyTravelsEvent>(_onGetCurrentLocation);
    on<ToggleViewEvent>((event, emit) {
      emit(HomeMyTravelsUpdated(isGrid: isGrid, selectedFiles: []));
    });
  }
  void _onAddMarkersList(
      AddMarkerListMyTravelEvent event, Emitter<HomeMyTravelsState> emit) async {
    emit(AddMarkerListMyTravelState(event.markerList));
  }

  onGetHomeMyTravels(
      GetHomeMyTravelsEvent event, Emitter<HomeMyTravelsState> emit) async {
    try {
      // emit(HomeMyTravelsLoading());
      final result = await getHomeMyTravelsUsecase(event.invitationsParams);
      result.fold(
          (failure) => emit(HomeMyTravelsFailure(
                failure,
              )), (user) {
        // totalItem = user.data?.meta?.totalItems ?? 0;

        emit(GetHomeMyTravelsSuccess(getHomeMyTravelsResponse: user));
      });
    } catch (e) {
      print("error  ${e.toString()}");
      emit(HomeMyTravelsFailure(
          ExceptionFailure("Something went wrong. Please try again.")));
    }
  }

  onActionHomeMyTravels(
      ActionEvent event, Emitter<HomeMyTravelsState> emit) async {
    try {
      emit(HomeMyTravelsLoading());
      final result = await actionHomeMyTravelsUsecase(event.actionEvent);
      result.fold(
        (failure) => emit(HomeMyTravelsFailure(
          failure,
        )),
        (user) => emit(ActionHomeMyTravelsSuccess(homeMyTravelsResponse: user)),
      );
    } catch (e) {
      print("error  ${e.toString()}");
      emit(HomeMyTravelsFailure(
          ExceptionFailure("Something went wrong. Please try again.")));
    }
  }

  void _onGetCurrentLocation(
      FetchCurrentLocationMyTravelsEvent event, Emitter<HomeMyTravelsState> emit) async {
    try {
      emit(HomeMyTravelsLoading());
      final result = await _getCurrentLocationUseCase();
      result.fold(
            (failure) => emit(HomeMyTravelsFailure(failure)),
            (position) {
          emit(FetchCurrentLocationMyTravelsState(position));
        },
      );
    } catch (e) {
      debugPrint(e.toString());
      emit(HomeMyTravelsFailure(ExceptionFailure(e.toString())));
    }
  }
}


