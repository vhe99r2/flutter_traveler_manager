import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import '../../../../../core/error/failures.dart';
import '../../data/models/SpecificUserData.dart';
import '../../data/models/SpecificUserSearchResponse.dart';
import '../../domain/use_cases/get_specific_users_usecases.dart';

part 'specific_users_event.dart';
part 'specific_users_state.dart';

class SpecificUsersBloc extends Bloc<SpecificUsersEvent, SpecificUsersState> {
  final GetSpecificUsersUsecases _getSpecificUsersUsecases;

  String search = "";
  List<SpecificUserData> selectedUser = [];

  SpecificUsersBloc(this._getSpecificUsersUsecases)
      : super(SpecificUsersInitial()) {
    on<GetSpecificUserEvent>((event, emit) async {
      try {
        if (search.isNotEmpty) {
          emit(SpecificUsersLoadingState());
          final result = await _getSpecificUsersUsecases(search);

          result.fold(
            (failure) => emit(GetSpecificUserFailureState(failure)),
            (user) {
              emit(GetSpecificUserSuccessState(user));
            },
          );
        }
      } catch (e) {
        emit(GetSpecificUserFailureState(
            ExceptionFailure("Something went wrong. Please try again.")));
      }
    });

    on<SelectUserEvent>((event, emit) {
      emit(SelectUserSuccessState(event.data));
    });
  }
}
