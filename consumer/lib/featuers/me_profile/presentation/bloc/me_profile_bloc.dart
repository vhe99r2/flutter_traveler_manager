import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:flutter/cupertino.dart';
import 'package:meta/meta.dart';
import 'package:tmo/featuers/dashboard/presentation/bloc/bottom_navigation_bloc.dart';
import 'package:tmo/featuers/me_profile/data/models/ProfileData.dart';
import 'package:tmo/featuers/me_profile/data/models/UserInfo.dart';

import '../../../../core/constant/strings.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../../../verifyOtp/data/models/ConsumerVerifyData.dart';
import '../../domain/use_cases/get_cached_oragnization_detail_usecase.dart';
import '../../domain/use_cases/get_profile_data_usecase.dart';

part 'me_profile_event.dart';
part 'me_profile_state.dart';

class MeProfileBloc extends Bloc<MeProfileEvent, MeProfileState> {
  final LocalOrganizationDataUseCase _localOrganizationDataUseCase;
  final GetProfileDataUsecase _profileDataUsecase;
  final BottomNavigationBloc bottomNavigationBloc;
  late StreamSubscription bottomNavSubscription;
  DateTime? _lastFetchTime;

  MeProfileBloc(this._localOrganizationDataUseCase, this._profileDataUsecase, this.bottomNavigationBloc)
      : super(MeProfileInitial()) {

    bottomNavSubscription = bottomNavigationBloc.stream.listen((bottomNavState) {
      if (bottomNavState is OnTabClick) {
        // Index 2 is "Me" when logged in
        if (bottomNavState.selected == 2 && bottomNavigationBloc.isLoginSuccess) {
          if (bottomNavigationBloc.isUpdateProfileMeRefresh) {
            add(GetUserProfileDataEvent());
          }
        }
      }
    });

    on<MeProfileEvent>((event, emit) {});
    on<GetOrganizationDataEvent>((event, emit) async {
      try {
        final result = await _localOrganizationDataUseCase(NoParams());
        result.fold(
          (failure) => emit(MeProfileFail(failure)),
          (user) => emit(GetOrganizationDataState(user)),
        );
      } catch (e) {
        emit(MeProfileFail(CacheFailure()));
      }
    });

    on<GetUserProfileDataEvent>(_onProfileData);
  }

  void _onProfileData(
      GetUserProfileDataEvent event, Emitter<MeProfileState> emit) async {
    // Throttling removed to allow refreshes after profile updates
    
    try {
      emit(MeProfileLoading());
      final result = await _profileDataUsecase(NoParams());

      result.fold(
        (failure) => emit(MeProfileFail(failure)),
        (user) {
          _lastFetchTime = DateTime.now();
          emit(GetUserProfileDataSuccessState(user.data!));
        },
      );
    } catch (e) {
      debugPrint(e.toString());
      emit(MeProfileFail(ExceptionFailure(unKnowErrorMessage)));
    }
  }

  @override
  Future<void> close() {
    bottomNavSubscription.cancel();
    return super.close();
  }
}
