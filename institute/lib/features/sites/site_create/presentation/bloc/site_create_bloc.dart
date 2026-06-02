import 'package:bloc/bloc.dart';
import 'package:flutter/cupertino.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:tmo_institution/core/error/failures.dart';
import 'package:tmo_institution/core/usecases/usecase.dart';
import 'package:tmo_institution/features/explore/domain/use_cases/get_current_location_use_case.dart';
import 'package:tmo_institution/features/sites/site_create/data/models/CreateSiteParams.dart';
import 'package:tmo_institution/features/sites/site_create/domain/usecases/get_region_level_usecases.dart';
import 'package:tmo_institution/features/sites/site_create/domain/usecases/get_site_create_detail_usecases.dart';
import 'package:tmo_institution/features/sites/site_create/domain/usecases/get_site_name_avaiablity_usecases.dart';
import 'package:tmo_institution/features/sites/site_create/domain/usecases/update_usecases.dart';
import 'package:tmo_institution/features/sites/site_create/domain/usecases/usecases.dart';
import 'package:tmo_institution/features/sites/site_create/presentation/bloc/site_create_event.dart';
import 'package:tmo_institution/features/sites/site_create/presentation/bloc/site_create_state.dart';
import 'package:tmo_institution/features/sites/site_duplicate/domain/usecases/get_site_create_detail_usecases.dart';
import 'package:tmo_institution/features/sites/site_item/data/models/TmoSiteDataItems.dart';


class SiteCreateBloc extends Bloc<SiteCreateEvent, SiteCreateState> {
  final SiteCreateUsecase siteCreateUseCase;
  final UpdateSiteCreateUsecase updateSiteCreateUsecase;
  final GetSiteCreateDetailUsecases getSiteCreateDetailUsecases;
  final GetCurrentLocationUseCase getCurrentLocationUseCase;
  final GetSiteNameAvailabilityUsecases getSiteNameAvailabilityUsecases;
   final GetRegionLevelUsecases getRegionLevelUsecase;
   final GetSiteDuplicateLanguagesDetailUsecases getSiteDuplicateLanguagesDetailUsecases;

  CreateSiteParams? paramsObj = CreateSiteParams();
  TmoSiteDataItems? editSiteData;
  int? siteId;
  String regionLevelStr = "";
  int languageId = 0;
  String languageName = "";
  int totalPage = 1;
  int currentPage = 1;
  int pageSize = 10;
  String search = "";



  SiteCreateBloc(
      {required this.siteCreateUseCase,
      required this.updateSiteCreateUsecase,
      required this.getSiteCreateDetailUsecases,
      required this.getCurrentLocationUseCase,
      required this.getSiteNameAvailabilityUsecases,
      required this.getRegionLevelUsecase,
      required this.getSiteDuplicateLanguagesDetailUsecases})
      : super(SiteCreatePopupInitial()) {
    on<CreateSiteCreateEvent>(onSubmit);
    on<GetSelectedLocationEvent>(onSelectedLocation);
    on<GetCurrentLocationEvent>(onFetchCurrentLocation);
    // on<UpdateSiteCreateEvent>(onUpdateSiteCreateData);
    on<GetSiteCreateDetailEvent>(onGetSiteCreateDetail);
    on<CheckSiteNameAvailableEvent>(onGetSiteNameAvailable);
    on<GetRegionLevelEvent>(onGetRegionLevelData);
    on<GetLanguageEvent>(onGetLanguageData);
  }

  void onGetSiteCreateDetail(
      GetSiteCreateDetailEvent event, Emitter<SiteCreateState> emit) async {
    try {
      emit(SiteCreatePopupLoading());
      final result = await getSiteCreateDetailUsecases(event.detailId);
      result.fold(
        (failure) => emit(SiteCreatePopupFailure(
          failure,
        )),
        (user) {
          emit(GetSiteCreateDetailDataSuccess(user.data!));
        },
      );
    } catch (e) {
      emit(SiteCreatePopupFailure(
          ExceptionFailure("Something went wrong. Please try again.")));
    }
  }

  void onGetSiteNameAvailable(
      CheckSiteNameAvailableEvent event, Emitter<SiteCreateState> emit) async {
    try {
      emit(SiteCreatePopupLoading());
      final result = await getSiteNameAvailabilityUsecases(event.params);
      result.fold(
        (failure) => emit(SiteCreatePopupFailure(
          failure,
        )),
        (user) {
          emit(GetSiteNameAvailableSuccess(user));
        },
      );
    } catch (e) {
      emit(SiteCreatePopupFailure(
          ExceptionFailure("Something went wrong. Please try again.")));
    }
  }

  void onFetchCurrentLocation(
      GetCurrentLocationEvent event, Emitter<SiteCreateState> emit) async {
    try {
      //emit(LoadingState());
      final result = await getCurrentLocationUseCase();
      result.fold(
        (failure) => emit(SiteCreatePopupFailure(failure)),
        (position) {
          emit(GetCurrentLocationState(
              LatLng(position.latitude, position.longitude)));
        },
      );
    } catch (e) {
      debugPrint(e.toString());
      emit(SiteCreatePopupFailure(ExceptionFailure(e.toString())));
    }
  }

  void onSelectedLocation(
      GetSelectedLocationEvent event, Emitter<SiteCreateState> emit) async {
    try {
      emit(GetSelectedLocationState(event.selectedLocation));
    } catch (e) {
      debugPrint(e.toString());
      emit(SiteCreatePopupFailure(ExceptionFailure(e.toString())));
    }
  }

  void onSubmit(
      CreateSiteCreateEvent event, Emitter<SiteCreateState> emit) async {
    try {
      emit(SiteCreatePopupLoading());
      final result = await siteCreateUseCase(event.param);
      result.fold(
        (failure) => emit(SiteCreatePopupFailure(
          failure,
        )),
        (user) => emit(SiteCreatePopupSuccess()),
      );
    } catch (e) {
      print("error  ${e.toString()}");
      emit(SiteCreatePopupFailure(
          ExceptionFailure("Something went wrong. Please try again.")));
    }
  }

  onUpdateSiteCreateData(
      UpdateSiteCreateEvent event, Emitter<SiteCreateState> emit) async {
    try {
      emit(SiteCreatePopupLoading());
      final result = await updateSiteCreateUsecase(event.params);
      result.fold(
        (failure) => emit(SiteCreatePopupFailure(
          failure,
        )),
        (user) => emit(SiteCreateUpdateDataSuccess()),
      );
    } catch (e) {
      print("error  ${e.toString()}");
      emit(SiteCreatePopupFailure(
          ExceptionFailure("Something went wrong. Please try again.")));
    }
  }

  onGetRegionLevelData(
      GetRegionLevelEvent event, Emitter<SiteCreateState> emit) async {
    try {
      emit(SiteCreatePopupLoading());
      final result = await getRegionLevelUsecase(NoParams());
      result.fold(
            (failure) => emit(SiteCreatePopupFailure(
          failure,
        )),
            (user) => emit(GetRegionLevelSuccess(user.data!)),
      );
    } catch (e) {
      print("error  ${e.toString()}");
      emit(SiteCreatePopupFailure(
          ExceptionFailure("Something went wrong. Please try again.")));
    }
  }

  onGetLanguageData(
      GetLanguageEvent event, Emitter<SiteCreateState> emit) async {
    try {
      emit(SiteCreatePopupLoading());
      final result = await getSiteDuplicateLanguagesDetailUsecases(NoParams());
      result.fold(
            (failure) => emit(SiteCreatePopupFailure(
          failure,
        )),
            (user) => emit(GetLanguageResponseSuccess(user.data!)),
      );
    } catch (e) {
      print("error  ${e.toString()}");
      emit(SiteCreatePopupFailure(
          ExceptionFailure("Something went wrong. Please try again.")));
    }
  }


}
