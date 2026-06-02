import 'package:bloc/bloc.dart';
import 'package:flutter/cupertino.dart';
import 'package:tmo_institution/features/verifyOtp/domain/use_cases/send_a_push_notification_usecase.dart';

import '../../../../core/constant/strings.dart';
import '../../../../core/error/failures.dart';
import '../../data/models/newResponse/Verify_otp_organization_response.dart';
import '../../domain/use_cases/verify_otp_usecase.dart';

part 'verify_otp_event.dart';
part 'verify_otp_state.dart';

class VerifyOtpBloc extends Bloc<VerifyOtpEvent, VerifyOtpState> {
  final VerifyOtpUseCase _verifyOtpUseCase;
  final SendPushUseCase _sendPushUseCase;

  VerifyOtpBloc(this._verifyOtpUseCase, this._sendPushUseCase)
      : super(VerifyOtpInitial()) {
    on<VerifyOtp>(_onVerifyOtp);
    on<SendPushNotificationEvent>(_onSendPush);
  }

  void _onVerifyOtp(VerifyOtp event, Emitter<VerifyOtpState> emit) async {
    try {
      emit(VerifyOtpLoading());
      final result = await _verifyOtpUseCase(event.params);
      print("successfull");
      result.fold((failure) => emit(VerifyOtpFail(failure)),
          (user) => emit(VerifyOtpSuccess(user)));
    } catch (e) {
      debugPrint(e.toString());
      emit(VerifyOtpFail(ExceptionFailure(unKnowErrorMessage)));
    }
  }

  void _onSendPush(
      SendPushNotificationEvent event, Emitter<VerifyOtpState> emit) async {
    try {
      emit(VerifyOtpLoading());
      final result = await _sendPushUseCase(event.params);
      print("successfull");
      result.fold((failure) => emit(VerifyOtpFail(failure)),
          (user) => emit(VerifyOtpSuccess(user)));
    } catch (e) {
      debugPrint(e.toString());
      emit(VerifyOtpFail(ExceptionFailure(unKnowErrorMessage)));
    }
  }
}
