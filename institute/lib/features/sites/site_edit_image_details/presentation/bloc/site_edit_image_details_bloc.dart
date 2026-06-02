import 'package:bloc/bloc.dart';
import 'package:flutter/cupertino.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:tmo_institution/core/error/failures.dart';
import 'package:tmo_institution/features/sites/site_create/data/models/CreateSiteParams.dart';
import 'package:tmo_institution/features/sites/site_edit_image_details/domain/usecases/get_site_create_detail_usecases.dart';
import 'package:tmo_institution/features/sites/site_edit_image_details/domain/usecases/update_usecases.dart';
import 'package:tmo_institution/features/sites/site_edit_image_details/domain/usecases/usecases.dart';
import 'package:tmo_institution/features/sites/site_edit_image_details/presentation/bloc/site_edit_image_details_event.dart';
import 'package:tmo_institution/features/sites/site_edit_image_details/presentation/bloc/site_edit_image_details_state.dart';


import '../../../../explore/domain/use_cases/get_current_location_use_case.dart';

class SiteEditImageDetailsBloc extends Bloc<
    SiteEditImageDetailsEvent, SiteEditImageDetailsState> {
  final SiteEditImageDetailsUsecase siteEditImageDetailsUseCase;
  final UpdateSiteEditImageDetailsUsecase updateSiteEditImageDetailsUsecase;
  final GetSiteEditImageDetailsDetailUsecases
      getSiteEditImageDetailsDetailUsecases;
  final GetCurrentLocationUseCase getCurrentLocationUseCase;

  CreateSiteParams? paramsObj;
  int editImageIndex = 0;
  String siteName = "Site Name";

  SiteEditImageDetailsBloc(
      {required this.siteEditImageDetailsUseCase,
      required this.updateSiteEditImageDetailsUsecase,
      required this.getSiteEditImageDetailsDetailUsecases,
      required this.getCurrentLocationUseCase})
      : super(SiteEditImageDetailsPopupInitial()) {
    on<EditImageDetailsSiteEditImageDetailsEvent>(onSubmit);
    on<GetCurrentLocationsEvent>(onFetchCurrentLocation);
    on<GetSelectedLocationEvent>(onSelectedLocation);
    on<GetVideoPlayPause>(onVideoPlayPause);
    // on<UpdateSiteEditImageDetailsEvent>(onUpdateSiteEditImageDetailsData);
    // on<GetSiteEditImageDetailsDetailEvent>(onGetSiteEditImageDetailsDetail);
  }


  void onVideoPlayPause(GetVideoPlayPause event, Emitter<SiteEditImageDetailsState> emit){
    emit(VideoPlayPauseSuccess());
  }
  void onFetchCurrentLocation( GetCurrentLocationsEvent event, Emitter<SiteEditImageDetailsState> emit) async{
    try {
      //emit(LoadingState());
      final result = await getCurrentLocationUseCase();
      result.fold(
            (failure) => emit(SiteEditImageDetailsPopupFailure(failure)),
            (position) {
              print("Current  ${position.latitude}  ${position.longitude}");

          emit(GetCurrentLocationState(LatLng(position.latitude,position.longitude)));
        },
      );
    } catch (e) {
      debugPrint(e.toString());
      print("Current error");
      emit(SiteEditImageDetailsPopupFailure(ExceptionFailure(e.toString())));
    }
  }

  void onSelectedLocation(
      GetSelectedLocationEvent event, Emitter<SiteEditImageDetailsState> emit) async {
    try {
      emit(GetSelectedLocationState(event.selectedLocation));
    } catch (e) {
      debugPrint(e.toString());
      emit(SiteEditImageDetailsPopupFailure(ExceptionFailure(e.toString())));
    }
  }

  void onGetSiteEditImageDetailsDetail(GetSiteEditImageDetailsDetailEvent event,
      Emitter<SiteEditImageDetailsState> emit) async {
    try {
      emit(SiteEditImageDetailsPopupLoading());
      final result = await getSiteEditImageDetailsDetailUsecases(10);
      result.fold(
        (failure) => emit(SiteEditImageDetailsPopupFailure(
          failure,
        )),
        (user) {
          emit(GetSiteEditImageDetailsDataSuccess(user.data!));
        },
      );
    } catch (e) {
      print("error  ${e.toString()}");
      emit(SiteEditImageDetailsPopupFailure(
          ExceptionFailure("Something went wrong. Please try again.")));
    }
  }

  void onSubmit(EditImageDetailsSiteEditImageDetailsEvent event,
      Emitter<SiteEditImageDetailsState> emit) async {
    try {
      emit(SiteEditImageDetailsPopupLoading());
      final result = await siteEditImageDetailsUseCase(event.param);
      result.fold(
        (failure) => emit(SiteEditImageDetailsPopupFailure(
          failure,
        )),
        (user) => emit(SiteEditImageDetailsPopupSuccess()),
      );
    } catch (e) {
      print("error  ${e.toString()}");
      emit(SiteEditImageDetailsPopupFailure(
          ExceptionFailure("Something went wrong. Please try again.")));
    }
  }

  onUpdateSiteEditImageDetailsData(UpdateSiteEditImageDetailsEvent event,
      Emitter<SiteEditImageDetailsState> emit) async {
    try {
      emit(SiteEditImageDetailsPopupLoading());
      final result = await updateSiteEditImageDetailsUsecase(event.params);
      result.fold(
        (failure) => emit(SiteEditImageDetailsPopupFailure(
          failure,
        )),
        (user) => emit(SiteEditImageDetailsUpdateDataSuccess()),
      );
    } catch (e) {
      print("error  ${e.toString()}");
      emit(SiteEditImageDetailsPopupFailure(
          ExceptionFailure("Something went wrong. Please try again.")));
    }
  }
}
