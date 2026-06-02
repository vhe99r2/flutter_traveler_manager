import 'package:bloc/bloc.dart';
import 'package:flutter/cupertino.dart';
import 'package:meta/meta.dart';
import 'package:tmo/featuers/verifyOtp/data/models/resend/resend_response_model.dart';
import 'package:tmo/featuers/verifyOtp/data/models/verify_otp_response.dart';
import 'package:tmo/featuers/verifyOtp/domain/use_cases/resend_otp_usecase.dart';
import 'package:tmo/featuers/verifyOtp/domain/use_cases/verify_otp_usecase.dart';

import '../../../../core/constant/strings.dart';
import '../../../../core/error/failures.dart';
import '../../../confirmOtp/presentation/bloc/confirm_otp_bloc.dart';
import '../../data/models/Consumer_verify_otp_response.dart';

part 'verify_otp_event.dart';
part 'verify_otp_state.dart';

class VerifyOtpBloc extends Bloc<VerifyOtpEvent, VerifyOtpState> {
  final VerifyOtpUseCase _verifyOtpUseCase;
  final ResendOtpUseCase _resendOtpUseCase;

  VerifyOtpBloc(this._verifyOtpUseCase,this._resendOtpUseCase) : super(VerifyOtpInitial()) {
    on<VerifyOtp>(_onVerifyOtp);
    on<ResendOtpEvent>(_onResendOtp);
  }


  void _onVerifyOtp(VerifyOtp event, Emitter<VerifyOtpState> emit) async {
    try {
      emit(VerifyOtpLoading());
      final result = await _verifyOtpUseCase(event.params);

      result.fold(
            (failure) => emit(VerifyOtpFail(failure)),
            (user){

          emit(VerifyOtpSuccess(user));},
      );
    } catch (e) {
      debugPrint(e.toString());
      emit(VerifyOtpFail(ExceptionFailure(unKnowErrorMessage)));
    }
  }

  void _onResendOtp(ResendOtpEvent event ,Emitter<VerifyOtpState> emit) async{
    try {
      emit(VerifyOtpLoading());
      final result = await _resendOtpUseCase(event.params);
      result.fold(
            (failure) => emit(VerifyOtpFail(failure)),
            (user){
          emit(ResendVerifyOtpSuccess(user));},
      );
    } catch (e) {
      debugPrint(e.toString());
      emit(VerifyOtpFail(ExceptionFailure(unKnowErrorMessage)));
    }
  }
}
