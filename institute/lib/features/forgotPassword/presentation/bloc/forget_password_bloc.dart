import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/cupertino.dart';

import '../../../../core/error/failures.dart';
import '../../data/models/forgot_password_response.dart';
import '../../domain/use_cases/forget_password_usecase.dart';

part 'forget_password_event.dart';
part 'forget_password_state.dart';

class ForgetPasswordBloc extends Bloc<ForgetPasswordEvent, ForgetPasswordState> {
 final ForgetPasswordUseCase _forgetPasswordUseCase;
  ForgetPasswordBloc(this._forgetPasswordUseCase) : super(ForgetPasswordInitial()) {
    on<SubmitEmail>(_onEmailSubmit);
  }
 void _onEmailSubmit(SubmitEmail event, Emitter<ForgetPasswordState> emit) async {
   try {
     emit(ForgetPasswordLoading());
     final result = await _forgetPasswordUseCase(event.email);
     result.fold(
           (failure) => emit(ApiCallFailState(failure)),

           (user) => emit(ApiCallSuccessState(user)),
     );
   } catch (e) {
     emit(ApiCallFailState(ExceptionFailure(e.toString())));
   }
 }
}
