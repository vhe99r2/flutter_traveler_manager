import 'package:bloc/bloc.dart';
import 'package:flutter/cupertino.dart';
import 'package:meta/meta.dart';
import 'package:tmo/core/constant/strings.dart';
import 'package:tmo/featuers/signin/data/models/user/authentication_response_model.dart';
import 'package:tmo/featuers/signin/domain/entities/user/user.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../../domain/use_cases/get_cached_user_usecase.dart';
import '../../domain/use_cases/sign_in_usecase.dart';

part 'signin_event.dart';
part 'signin_state.dart';

class SignInBloc extends Bloc<SignInEvent, SignInState> {
  final GetCachedUserUseCase _getCachedUserUseCase;
  final SignInUseCase _signInUseCase;
  SignInBloc(this._signInUseCase,
      this._getCachedUserUseCase,) : super(SignInInitial()) {
    on<SignInUser>(_onSignIn);
    on<CheckUser>(_onCheckUser);
  }



  void _onSignIn(SignInUser event, Emitter<SignInState> emit) async {
    try {
      emit(UserLoading());
      final result = await _signInUseCase(event.params);
      result.fold(
            (failure) => emit(UserLoggedFail(failure)),
            (user){
          emit(UserLogged(user));},
      );
    } catch (e) {
      debugPrint(e.toString());
      emit(UserLoggedFail(ExceptionFailure(unKnowErrorMessage)));
    }
  }
  void _onCheckUser(CheckUser event, Emitter<SignInState> emit) async {
    try {
      emit(UserLoading());
      final result = await _getCachedUserUseCase(NoParams());
      result.fold(
            (failure) => emit(UserLoggedFail(failure)),
            (user) => emit(UserLoggedLocal(user)),
      );
    } catch (e) {
      emit(UserLoggedFail(ExceptionFailure(unKnowErrorMessage)));
    }
  }
}
