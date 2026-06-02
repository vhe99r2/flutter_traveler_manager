import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:tmo/core/constant/strings.dart';
import 'package:tmo/featuers/signup/data/models/sitePreference/SitePreferenceData.dart';
import 'package:tmo/featuers/signup/data/models/user/signup_response.dart';
import 'package:tmo/featuers/signup/domain/entities/user/user.dart';
import 'package:tmo/featuers/signup/domain/use_cases/get_cached_user_usecase.dart';
import 'package:tmo/featuers/signup/domain/use_cases/get_site_preference_use_case.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../../data/models/Language/lang_model.dart';
import '../../domain/use_cases/consumer_sign_up_usecase.dart';
import '../../domain/use_cases/language_usecase.dart';
part 'signup_event.dart';
part 'signup_state.dart';

class SignupBloc extends Bloc<SignupEvent, SignupState> {
  final ConsumerSignUpUsecase _signUpUseCase;
  final GetSitePreferenceUseCase _getSitePreferenceUseCase;
  final GetLanguages _getLanguages;

  SignupBloc(this._signUpUseCase,this._getSitePreferenceUseCase, this._getLanguages,) : super(SignupInitial()) {
    on<CheckUser>(_onCheckUser);
    on<SignUpUser>(_onSignUp);
    on<GetSitePreferenceEvent>(_onGetPreference);
    on<GetLanguagesEvent>(_onGetLanguages);
  }

  void _onCheckUser(CheckUser event, Emitter<SignupState> emit) async {
    // try {
    //   emit(SignupLoading());
    //   final result = await _getCachedUserUseCase(NoParams());
    //   result.fold(
    //         (failure) => emit(SignupCreateFail(failure)),
    //         (user) => emit(UserCreate()),
    //   );
    // } catch (e) {
    //   emit(SignupCreateFail(ExceptionFailure("Something went wrong. Please try again.")));
    // }
  }

  void _onSignUp(SignUpUser event, Emitter<SignupState> emit) async {
    try {
      emit(SignupLoading());
      final result = await _signUpUseCase(event.params);
      result.fold(
        (failure) => emit(SignupCreateFail(failure)),
        (user) => emit(UserCreate(user)),
      );
    } catch (e) {
      emit(SignupCreateFail(
          ExceptionFailure("Something went wrong. Please try again.")));
    }
  }

  void _onGetPreference(GetSitePreferenceEvent event, Emitter<SignupState> emit) async {
    try {
      emit(SignupLoading());
      final result = await _getSitePreferenceUseCase(NoParams());
      result.fold(
            (failure) => emit(SignupCreateFail(failure)),
            (user) => emit(GetSitePreferenceSuccess(user.data!)),
      );
    } catch (e) {
      emit(SignupCreateFail(
          ExceptionFailure("Something went wrong. Please try again.")));
    }
  }
  void _onGetLanguages(GetLanguagesEvent event, Emitter<SignupState> emit) async {
    try {
      emit(SignupLoading());
      final result = await _getLanguages(NoParams());
      result.fold(
            (failure) => emit(SignupCreateFail(failure)),
            (languages) => emit(GetLanguagesSuccess(languages)),
      );
    } catch (e) {
      emit(SignupCreateFail(
          ExceptionFailure("Failed to load languages. Please try again.")));
    }
  }
}
