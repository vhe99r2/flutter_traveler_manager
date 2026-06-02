import 'package:bloc/bloc.dart';
import 'package:flutter/cupertino.dart';
import 'package:geocoding/geocoding.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:tmo_institution/core/error/failures.dart';
import 'package:tmo_institution/features/sites/site_create/data/models/CreateSiteParams.dart';
import 'package:tmo_institution/features/sites/site_message/domain/usecases/get_site_create_detail_usecases.dart';
import 'package:tmo_institution/features/sites/site_message/domain/usecases/update_usecases.dart';
import 'package:tmo_institution/features/sites/site_message/domain/usecases/usecases.dart';
import 'package:tmo_institution/features/sites/site_message/presentation/bloc/site_message_event.dart';
import 'package:tmo_institution/features/sites/site_message/presentation/bloc/site_message_state.dart';

import '../../../../explore/domain/use_cases/get_current_location_use_case.dart';
import '../../../site_create/domain/usecases/get_site_create_detail_usecases.dart';

class SiteMessageBloc extends Bloc<SiteMessageEvent, SiteMessageState> {
  final SiteMessageUsecase siteMessageUseCase;
  final UpdateSiteMessageUsecase updateSiteMessageUsecase;
  final GetSiteMessageDetailUsecases getSiteMessageDetailUsecases;
  final GetCurrentLocationUseCase getCurrentLocationUseCase;

  CreateSiteParams? paramsObj;
  String siteName = "Site Name";

  SiteMessageBloc(
      {required this.siteMessageUseCase,
      required this.updateSiteMessageUsecase,
      required this.getSiteMessageDetailUsecases,
      required this.getCurrentLocationUseCase})
      : super(SiteMessagePopupInitial()) {
    on<CreateSiteEvent>(onSubmit);
    on<UpdateSiteMessageEvent>(onUpdateSiteData);
    on<GetSiteMessageDetailEvent>(onGetSiteDetail);
    on<GetCurrentLocationItemEvent>(onFetchCurrentLocation);
  }

  void onGetSiteDetail(
      GetSiteMessageDetailEvent event, Emitter<SiteMessageState> emit) async {
    try {
      emit(SiteMessagePopupLoading());
      final result = await getSiteMessageDetailUsecases(event.id);
      result.fold(
        (failure) => emit(SiteMessagePopupFailure(
          failure,
        )),
        (user) {
          emit(GetSiteCreateDetailDataSuccess(user.data!));
        },
      );
    } catch (e) {
      print("error  ${e.toString()}");
      emit(SiteMessagePopupFailure(
          ExceptionFailure("Something went wrong. Please try again.")));
    }
  }

  void onFetchCurrentLocation(
      GetCurrentLocationItemEvent event, Emitter<SiteMessageState> emit) async {
    try {
      emit(SiteMessagePopupLoading());
      final result = await getCurrentLocationUseCase();
      result.fold(
            (failure) => emit(SiteMessagePopupFailure(failure)),
            (position) {
          debugPrint("Current Location: ${position.latitude}, ${position.longitude}");
          emit(GetCurrentLocationState(
              LatLng(position.latitude, position.longitude)));
        },
      );
    } catch (e) {
      debugPrint(e.toString());
      emit(SiteMessagePopupFailure(ExceptionFailure(e.toString())));
    }
  }


  void onSubmit(CreateSiteEvent event, Emitter<SiteMessageState> emit) async {
    try {
      emit(SiteMessagePopupLoading());
      List<Placemark> placemarks  =await placemarkFromCoordinates(double.parse(event.param.albumLatitude ?? "0.0"),
          double.parse(event.param.albumLongitude ?? "0.0"));
        print("PLaxce marketr ${placemarks.first.administrativeArea}");
      event.param.siteAddress = placemarks.isNotEmpty
          ?  "${placemarks.first.locality},${placemarks.first.administrativeArea}, ${placemarks.first.country}"
          : "Unknown Address";
      final result = await siteMessageUseCase(event.param);
      result.fold(
        (failure) => emit(SiteMessagePopupFailure(
          failure,
        )),
        (user) => emit(CreatedSiteDataSuccess(user.data)),
      );
    } catch (e) {
      print("error  ${e.toString()}");
      emit(SiteMessagePopupFailure(
          ExceptionFailure("Something went wrong. Please try again.")));
    }
  }

  onUpdateSiteData(
      UpdateSiteMessageEvent event, Emitter<SiteMessageState> emit) async {
    try {
      emit(SiteMessagePopupLoading());
      List<Placemark> placemarks  =await placemarkFromCoordinates(double.parse(event.param.albumLatitude ?? "0.0"),
          double.parse(event.param.albumLongitude ?? "0.0"));

      event.param.siteAddress = placemarks.isNotEmpty
          ? "${placemarks.first.locality},${placemarks.first.administrativeArea}, ${placemarks.first.country}"
          : "Unknown Address";
      final result = await updateSiteMessageUsecase(event.param);
      result.fold(
        (failure) => emit(SiteMessagePopupFailure(
          failure,
        )),
        (user) => emit(SiteMessageUpdateDataSuccess(user.data)),
      );
    } catch (e) {
      print("error  ${e.toString()}");
      emit(SiteMessagePopupFailure(
          ExceptionFailure("Something went wrong. Please try again.")));
    }
  }
}
