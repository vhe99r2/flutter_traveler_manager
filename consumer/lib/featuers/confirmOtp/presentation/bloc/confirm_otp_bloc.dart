import 'package:bloc/bloc.dart';
import 'package:flutter/cupertino.dart';
import 'package:meta/meta.dart';
import 'package:tmo/featuers/confirmOtp/data/models/resand_otp_response.dart';
import '../../../../core/constant/strings.dart';
import '../../../../core/error/failures.dart';
import '../../data/models/confrim_otp_response.dart';
import '../../domain/use_cases/confirm_otp_usecase.dart';
import '../../domain/use_cases/resend_otp_usecase.dart';

part 'confirm_otp_event.dart';
part 'confirm_otp_state.dart';

class ConfirmOtpBloc extends Bloc<ConfirmOtpEvent, ConfirmOtpState> {
  final ConfirmOtpUsecase _ConfirmOtpUseCase;
  final ResendOtpUsecase _resendOtpUsecae;

  ConfirmOtpBloc(this._ConfirmOtpUseCase,this._resendOtpUsecae) : super(ConfirmOtpInitial()) {
    on<ConfirmOtp>(_onConfirmOtp);
    on<ResendOtpEvent>(_onResendOtp);
  }


  void _onConfirmOtp(ConfirmOtp event, Emitter<ConfirmOtpState> emit) async {
    try {
      emit(ConfirmOtpLoading());
      final result = await _ConfirmOtpUseCase(event.params);

      result.fold(
            (failure) => emit(ConfirmOtpFail(failure)),
            (user){
          emit(ConfirmOtpSuccess(user));},
      );
    } catch (e) {
      debugPrint(e.toString());
      emit(ConfirmOtpFail(ExceptionFailure(unKnowErrorMessage)));
    }
  }

  void _onResendOtp(ResendOtpEvent event ,Emitter<ConfirmOtpState> emit) async{
    try {
      emit(ConfirmOtpLoading());
      final result = await _resendOtpUsecae(event.email);
      result.fold(
            (failure) => emit(ConfirmOtpFail(failure)),
            (user){
          emit(ResendOtpSuccess(user));},
      );
    } catch (e) {
      debugPrint(e.toString());
      emit(ConfirmOtpFail(ExceptionFailure(unKnowErrorMessage)));
    }
  }
}
