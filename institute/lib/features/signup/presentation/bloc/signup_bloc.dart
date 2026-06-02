import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:tmo_institution/features/signup/data/models/companySize/CompanySizeData.dart';
import 'package:tmo_institution/features/signup/data/models/primaryUseOfApp/primary_use_of_app_response.dart';
import 'package:tmo_institution/features/signup/data/models/yourRole/your_role_data.dart';
import 'package:tmo_institution/features/signup/domain/use_cases/get_organization_collection_size_usecase.dart';
import 'package:tmo_institution/features/signup/domain/use_cases/get_organization_size_usecase.dart';
import 'package:tmo_institution/features/signup/domain/use_cases/get_organization_types_usecase.dart';
import 'package:tmo_institution/features/signup/domain/use_cases/get_primary_use_of_app_usecase.dart';
import 'package:tmo_institution/features/signup/domain/use_cases/get_your_role_usecase.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../../data/models/collectionSize/CollectionSizeData.dart';
import '../../data/models/organizationTypes/organization_type_data.dart';
import '../../data/models/user/signup_response.dart';
import '../../domain/use_cases/institution_sign_up_usecase.dart';

part 'signup_event.dart';
part 'signup_state.dart';

class SignupBloc extends Bloc<SignupEvent, SignupState> {
  final ConsumerSignUpUsecase _signUpUseCase;
  final GetPrimaryUseOfAppUsecase _primaryUseOfAppUsecase;
  final GetOrganizationSizeUsecase _organizationSizeUsecase;
  final GetOrganizationCollectionSizeUsecase _organizationCollectionSizeUsecase;
  final GetYourRoleUsecase _yourRoleUsecase;
  final GetOrganizationTypesUsecase _getOrganizationTypesUsecase;

  SignupBloc(
      this._signUpUseCase,
      this._primaryUseOfAppUsecase,
      this._organizationCollectionSizeUsecase,
      this._organizationSizeUsecase,
      this._yourRoleUsecase,
      this._getOrganizationTypesUsecase)
      : super(SignupInitial()) {
    on<CheckUser>(_onCheckUser);
    on<SignUpUser>(_onSignUp);
    on<GetPrimaryUseOfApp>(_onGetPrimaryUseOfApp);
    on<GetOrganizationSize>(_onGetOrganizationSize);
    on<GetOrganizationCollectionSize>(_onGetOrganizationCollectionSize);
    on<GetYourRole>(_onGetYourRole);
    on<GetOrganizationTypes>(_onGetOrgTypes);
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

  void _onGetPrimaryUseOfApp(
      GetPrimaryUseOfApp event, Emitter<SignupState> emit) async {
    try {
    //  emit(SignupLoading());
      final result = await _primaryUseOfAppUsecase(NoParams());
      result.fold(
        (failure) => emit(SignupCreateFail(failure)),
        (user) => emit(GetPrimaryUseOfAppSuccess(user)),
      );
    } catch (e) {
      emit(SignupCreateFail(
          ExceptionFailure("Something went wrong. Please try again.")));
    }
  }

  void _onGetOrganizationSize(
      GetOrganizationSize event, Emitter<SignupState> emit) async {
    try {
      // emit(SignupLoading());
      final result = await _organizationSizeUsecase(NoParams());
      result.fold(
        (failure) => emit(SignupCreateFail(failure)),
        (user) => emit(GetOrganizationSizeSuccess(user)),
      );
    } catch (e) {
      emit(SignupCreateFail(
          ExceptionFailure("Something went wrong. Please try again.")));
    }
  }

  void _onGetOrganizationCollectionSize(
      GetOrganizationCollectionSize event, Emitter<SignupState> emit) async {
    try {
      // emit(SignupLoading());
      final result = await _organizationCollectionSizeUsecase(NoParams());
      result.fold(
        (failure) => emit(SignupCreateFail(failure)),
        (user) => emit(GetOrganizationCollectionSizeSuccess(user)),
      );
    } catch (e) {
      emit(SignupCreateFail(
          ExceptionFailure("Something went wrong. Please try again.")));
    }
  }

  void _onGetYourRole(GetYourRole event, Emitter<SignupState> emit) async {
    try {
      // emit(SignupLoading());
      final result = await _yourRoleUsecase(NoParams());
      result.fold(
        (failure) => emit(SignupCreateFail(failure)),
        (user) => emit(GetYourRoleSuccess(user)),
      );
    } catch (e) {
      emit(SignupCreateFail(
          ExceptionFailure("Something went wrong. Please try again.")));
    }
  }

  void _onGetOrgTypes(GetOrganizationTypes event, Emitter<SignupState> emit) async {
    try {
      // emit(SignupLoading());
      final result = await _getOrganizationTypesUsecase(NoParams());
      result.fold(
            (failure) => emit(SignupCreateFail(failure)),
            (user) => emit(GetOrganizationTypeSuccess(user.data!)),
      );
    } catch (e) {
      emit(SignupCreateFail(
          ExceptionFailure("Something went wrong. Please try again.")));
    }
  }
}
