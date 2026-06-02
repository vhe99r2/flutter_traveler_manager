import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:flutter/cupertino.dart';
import 'package:meta/meta.dart';

import '../../../../core/constant/strings.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../../../dashboard/presentation/bloc/bottom_navigation_bloc.dart';
import '../../../me_profile/data/models/ProfileData.dart';
import '../../../me_profile/domain/use_cases/get_cached_oragnization_detail_usecase.dart';
import '../../../me_profile/domain/use_cases/get_profile_data_usecase.dart';
import '../../../verifyOtp/data/models/ConsumerVerifyData.dart';

part 'organization_event.dart';
part 'organization_state.dart';

class OrganizationBloc extends Bloc<OrganizationEvent, OrganizationState> {
  final LocalOrganizationDataUseCase _localOrganizationDataUseCase;
  final GetProfileDataUsecase _profileDataUsecase;
  late StreamSubscription bottomNavSubscription;// Add this flag
  final BottomNavigationBloc bottomNavigationBloc;
  OrganizationBloc(this._localOrganizationDataUseCase,this._profileDataUsecase,this.bottomNavigationBloc) : super(OrganizationInitialState()) {
    on<OrganizationEvent>((event, emit) {
    });

    bottomNavSubscription = bottomNavigationBloc.stream.listen((bottomNavState) {
      if (bottomNavState is OnTabClick) {
        if (bottomNavState.selected == 1 && bottomNavigationBloc.isLoginSuccess) {
         if(bottomNavigationBloc.isUpdateProfileHomeRefresh){
           add(GetUserProfileDataEvent());
         }
        }
      }
    });
    on<GetUserProfileDataEvent>(_onProfileData);
    // on<GetOrganizationDataEvent>((event, emit) async {
    //   try {
    //     final result = await _localOrganizationDataUseCase(NoParams());
    //     result.fold(
    //           (failure) => emit(OrganizationDataFail(failure)),
    //           (user) => emit(GetUserProfileDataSuccessState(user)),
    //     );
    //   } catch (e) {
    //     emit(OrganizationDataFail(CacheFailure()));
    //   }
    // });
  }

  void _onProfileData(GetUserProfileDataEvent event, Emitter<OrganizationState> emit) async{
    try {
      emit(OrganizationStateLoading());
      final result = await _profileDataUsecase(NoParams());

      result.fold(
            (failure) => emit(OrganizationDataFail(failure)),
            (user){
          emit(GetUserProfileDataSuccessState(user.data!));},
      );
    } catch (e) {
      debugPrint(e.toString());
      emit(OrganizationDataFail(ExceptionFailure(unKnowErrorMessage)));
    }
  }

  @override
  Future<void> close() {
    bottomNavSubscription.cancel();
    return super.close();
  }
}
