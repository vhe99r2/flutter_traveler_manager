import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:tmo_institution/features/Email_verification/data/models/email_verify_response_model.dart';
import 'package:tmo_institution/features/Email_verification/data/models/resend_email_response_model.dart';

import '../../../../core/error/failures.dart';
import '../../domain/use_cases/email_verify_use_case.dart';
import '../../domain/use_cases/resend_email_verify_use_case.dart';

part 'email_verification_event.dart';
part 'email_verification_state.dart';

class EmailVerificationBloc extends Bloc<EmailVerificationEvent, EmailVerificationState> {
  final EmailVerifyUseCase _emailVerifyUseCase;
  final ResendEmailVerifyUseCase _resendEmailVerifyUseCase;
  EmailVerificationBloc(this._emailVerifyUseCase,this._resendEmailVerifyUseCase) : super(EmailVerificationInitial()) {
    on<EmailVerifyEvent>(_onEmailSubmit);
    on<ResendEmailEvent>(_onResendEmailSubmit);
  }

  void _onEmailSubmit(EmailVerifyEvent event, Emitter<EmailVerificationState> emit) async {
    try {
      emit(EmailVerificationLoading());
      final result = await _emailVerifyUseCase(event.email);
      result.fold(
            (failure) => emit(EmailVerificationFailureState(failure)),

            (user) => emit(EmailVerifySuccessState(user)),
      );
    } catch (e) {
      emit(EmailVerificationFailureState(ExceptionFailure(e.toString())));
    }
  }
  void _onResendEmailSubmit(ResendEmailEvent event, Emitter<EmailVerificationState> emit) async {
    try {
      emit(EmailVerificationLoading());
      final result = await _resendEmailVerifyUseCase(event.email);
      result.fold(
            (failure) => emit(EmailVerificationFailureState(failure)),

            (user) => emit(ResendEmailSuccessState(user)),
      );
    } catch (e) {
      emit(EmailVerificationFailureState(ExceptionFailure(e.toString())));
    }
  }
}
