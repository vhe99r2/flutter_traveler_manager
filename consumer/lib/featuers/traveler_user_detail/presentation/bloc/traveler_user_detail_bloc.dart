import 'package:bloc/bloc.dart';
import 'package:flutter/cupertino.dart';
import 'package:geolocator/geolocator.dart';
import 'package:meta/meta.dart';

import '../../../../core/constant/strings.dart';
import '../../../../core/error/failures.dart';
import '../../../explore/data/models/defaulte_location/defaulte_location_data.dart';
import '../../../explore/data/models/ticket_invite_response.dart';
import '../../../explore/data/models/tmo_site_near_by_items.dart';
import '../../../explore/domain/use_cases/check_payment_status_usecase.dart';
import '../../../explore/domain/use_cases/get_current_location_use_case.dart';
import '../../../explore/domain/use_cases/get_default_location_use_case.dart';
import '../../../siteMapPreview/domain/usecase/get_Site_preview_by_id_usecase.dart';
import '../../data/model/Traveler_user_detail_response.dart';
import '../../domain/use_cases/get_traveler_detail_usecases.dart';

part 'traveler_user_detail_event.dart';
part 'traveler_user_detail_state.dart';

class TravelerUserDetailBloc extends Bloc<TravelerUserDetailEvent, TravelerUserDetailState> {

  final GetTravelerDetailUsecases _getTravelerDetailUsecases;
  final CheckPaymentStatusUseCase _checkPaymentStatusUseCase;
  final GetSitePreviewUseCase _getSitePreviewUseCase;
  final GetCurrentLocationUseCase _getCurrentLocationUseCase;
  final GetDefaultLocationUseCase _getDefaultLocationUseCase;

  TravelerUserDetailBloc(
      this._getTravelerDetailUsecases,
      this._checkPaymentStatusUseCase,
      this._getSitePreviewUseCase,
      this._getCurrentLocationUseCase,
      this._getDefaultLocationUseCase
      ) : super(TravelerUserDetailInitial()) {

    on<GetTravelerUserDetailEvent>(_onGetTravelerUserDetail);
    on<TravelerSiteDeeplinkEvent>(_onTravelerSiteDeeplink);
    on<CheckPaymentStatusOfSiteListEvent>(_onCheckPaymentStatusOfSiteList);
    on<TravelerGetDefaultLocation>(_onFetchDefaultLocation);
    on<TravelerFetchCurrentLocationEvent>(_onFetchCurrentLocation);
  }

  void _onGetTravelerUserDetail(GetTravelerUserDetailEvent event, Emitter<TravelerUserDetailState> emit) async {
    try {
      emit(TravelerDetailLoading());
      final result = await _getTravelerDetailUsecases(event.userId);
      result.fold(
            (failure) => emit(TravelerUserDetailFailure(failure)),
            (user) => emit(TravelerUserDetailSuccessState(response: user)),
      );
    } catch (e) {
      print("error  ${e.toString()}");
      emit(TravelerUserDetailFailure(ExceptionFailure(unKnowErrorMessage)));
    }
  }

  void _onTravelerSiteDeeplink(TravelerSiteDeeplinkEvent event, Emitter<TravelerUserDetailState> emit) async {
    try {
      final siteId = int.tryParse(event.siteId) ?? 0;
      emit(TravelerDetailLoading());
      final result = await _getSitePreviewUseCase(siteId);
      result.fold(
            (failure) => emit(TravelerUserDetailFailure(failure)),
            (user) {
          if (user.data.items?.isNotEmpty ?? false) {
            emit(TravelerSitePreviewByDeeplinkState(user.data.items!.first));
          } else {
            emit(TravelerUserDetailFailure(ExceptionFailure("Site not found")));
          }
        },
      );
    } catch (e) {
      debugPrint(e.toString());
      emit(TravelerUserDetailFailure(ExceptionFailure(unKnowErrorMessage)));
    }
  }

  void _onCheckPaymentStatusOfSiteList(CheckPaymentStatusOfSiteListEvent event, Emitter<TravelerUserDetailState> emit) async {
    if (event.item.isFree == 1) {
      emit(TravelerFreeSiteState(event.item));
      return;
    }

    try {
      emit(TravelerDetailLoading());
      final result = await _checkPaymentStatusUseCase(event.params);
      result.fold(
            (failure) => emit(TravelerUserDetailFailure(failure)),
            (user) {
          emit(TravelerCheckPaymentStatusState(user, event.item));
        },
      );
    } catch (e) {
      debugPrint(e.toString());
      emit(TravelerUserDetailFailure(ExceptionFailure(unKnowErrorMessage)));
    }
  }

  void _onFetchDefaultLocation(TravelerGetDefaultLocation event, Emitter<TravelerUserDetailState> emit) async {
    try {
      emit(TravelerDetailLoading());
      final result = await _getDefaultLocationUseCase();
      result.fold(
            (failure) => emit(TravelerUserDetailFailure(failure)),
            (position) {
          emit(TravelerGetDefaultLocationSuccessState(position.data!));
        },
      );
    } catch (e) {
      emit(TravelerUserDetailFailure(CacheFailure()));
    }
  }

  void _onFetchCurrentLocation(TravelerFetchCurrentLocationEvent event, Emitter<TravelerUserDetailState> emit) async {
    try {
      emit(TravelerDetailLoading());
      final result = await _getCurrentLocationUseCase();
      result.fold(
            (failure) => emit(TravelerUserDetailFailure(failure)),
            (position) {
          emit(TravelerFetchCurrentLocationState(position));
        },
      );
    } catch (e) {
      emit(TravelerUserDetailFailure(CacheFailure()));
    }
  }
}
