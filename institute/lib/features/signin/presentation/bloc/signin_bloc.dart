import 'package:bloc/bloc.dart';
import 'package:flutter/cupertino.dart';
import 'package:tmo_institution/features/signin/data/models/user/authentication_response_model.dart';
import 'package:tmo_institution/features/signin/domain/entities/user/user.dart';
import '../../../../core/constant/strings.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../../../organization/presentation/bloc/organization_bloc.dart';
import '../../../profile/data/models/ProfileData.dart';
import '../../../profile/domian/use_case/get_curator_profile_detail_usecase.dart';
import '../../domain/use_cases/sign_in_usecase.dart';

part 'signin_event.dart';
part 'signin_state.dart';

class SignInBloc extends Bloc<SignInEvent, SignInState> {
  final SignInUseCase _signInUseCase;

  SignInBloc(this._signInUseCase) : super(SignInInitial()) {
    on<SignInUser>(_onSignIn);

  }

  void _onSignIn(SignInUser event, Emitter<SignInState> emit) async {
    try {
      emit(UserLoading());
      final result = await _signInUseCase(event.params);
      result.fold(
        (failure) => emit(UserLoggedFail(failure)),
        (user) {
          emit(UserLogged(user));
        },
      );
    } catch (e) {
      debugPrint(e.toString());
      emit(UserLoggedFail(ExceptionFailure(unKnowErrorMessage)));
    }
  }

}
