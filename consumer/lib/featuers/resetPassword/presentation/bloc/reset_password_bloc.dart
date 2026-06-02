import 'package:bloc/bloc.dart';
import 'package:flutter/cupertino.dart';
import 'package:meta/meta.dart';
import 'package:tmo/featuers/resetPassword/domain/entities/reset_password_response.dart';
import 'package:tmo/featuers/resetPassword/domain/use_cases/Reset_password_usecase.dart';

import '../../../../core/constant/strings.dart';
import '../../../../core/error/failures.dart';

part 'reset_password_event.dart';
part 'reset_password_state.dart';

class ResetPasswordBloc extends Bloc<ResetPasswordEvent, ResetPasswordState> {

  final ResetPasswordUseCase _resetPasswordUseCase;
  ResetPasswordBloc(this._resetPasswordUseCase) : super(ResetPasswordInitial()) {
    on<ResetPasswordSubmitEvent>(_onResetPasswordConfirm);
  }
  void _onResetPasswordConfirm(ResetPasswordSubmitEvent event, Emitter<ResetPasswordState>  emit) async{
    try {
      emit(ResetPasswordLoadingState());
      final result = await _resetPasswordUseCase(event.params);

      result.fold(
            (failure) => emit(ResetPasswordFail(failure)),
            (user){
          emit(ResetPasswordSuccessState(user));},
      );
    } catch (e) {
      debugPrint(e.toString());
      emit(ResetPasswordFail(ExceptionFailure(unKnowErrorMessage)));
    }
  }
}
