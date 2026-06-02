import 'dart:ui';

import 'package:bloc/bloc.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:meta/meta.dart';
import '../../../../core/constant/strings.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../../../localization/domain/use_case/sync_remote_translations.dart';
import '../../domain/use_cases/get_cached_clear_usecase.dart';
import '../../domain/use_cases/get_cached_user_usecase.dart';

part 'bottom_navigation_event.dart';
part 'bottom_navigation_state.dart';

class BottomNavigationBloc extends Bloc<BottomNavigationEvent, BottomNavigationState> {
  final DashboardGetCachedUserUseCase _getCachedUserUseCase;
  final ClearCachedUserUseCase _getClearCachedUseCase;
  final SyncRemoteTranslations syncUseCase;
  bool isPageCollectionAddEdit = false;
  bool isTmoSiteAddAndEditRefresh = false;
  bool isUpdateProfileHomeRefresh = false;
  bool isUpdateProfileMeRefresh = false;
  bool isRegionally = false;
  bool isSelectedBack = false;
  bool isLoginUser = false;
  LatLng currentLocation = LatLng(0, 0);

  BottomNavigationBloc(this._getCachedUserUseCase, this._getClearCachedUseCase,this.syncUseCase)
      : super(BottomNavigationInitial()) {

    on<AfterLoginEvent>((event, emit) {
      emit(AfterLoginState());
    });

    on<ChangeLanguageEvent>((event, emit) {
      emit(ChangeLanguageSuccessState());
    });

    on<OnTabClickEvent>((event, emit) {
      emit(OnTabClick(event.selectedIndex));
    });


    on<CheckUserLoginEvent>((event, emit) async {
      try {
        final result = await _getCachedUserUseCase(NoParams());
        result.fold(
          (failure) => emit(DashboardUserLoggedFail(failure)),
          (user) => emit(UserLoginSuccessState(user)),
        );
      } catch (e) {
        emit(DashboardUserLoggedFail(ExceptionFailure(unKnowErrorMessage)));
      }
    });

    on<CheckUserLogOutEvent>((event, emit) async {
      try {
        final result = await _getClearCachedUseCase(NoParams());
        result.fold(
          (failure) => emit(DashboardUserLoggedFail(failure)),
          (user) => emit(AfterLogOutState()),
        );
      } catch (e) {
        emit(DashboardUserLoggedFail(ExceptionFailure(unKnowErrorMessage)));
      }
    });
  }
}
