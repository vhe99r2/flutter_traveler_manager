import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:tmo/featuers/add_traveler_connection/data/models/AddTravelerConnectionResponse.dart';
import 'package:tmo/featuers/add_traveler_connection/domain/use_cases/add_traveler_connection_usecase.dart';
import '../../../../core/error/failures.dart';

part 'add_traveler_connection_event.dart';
part 'add_traveler_connection_state.dart';

class AddTravelerConnectionBloc extends Bloc<AddTravelerConnectionEvent, AddTravelerConnectionState> {

   final AddTravelerConnectionUsecase _addTravelerConnectionUsecase;

  AddTravelerConnectionBloc(this._addTravelerConnectionUsecase) : super(AddTravelerConnectionInitial()) {
    on<AddTravelerConnectionEvent>((event, emit) {
      // TODO: implement event handler
    });

    on<AddConnectionEvent>((event, emit) async{

      try {
        emit(AddConnectionLoading());
        final result = await _addTravelerConnectionUsecase(
            AddConnectionParams(event.emailOrUserName));
        result.fold(
              (failure) => emit(AddConnectionFailure(
            failure,
          )),
              (user) => emit(AddConnectionSuccess(user)),
        );
      } catch (e) {
        print("error  ${e.toString()}");
        emit(AddConnectionFailure(
            ExceptionFailure("Something went wrong. Please try again.")));
      }
    });
  }
}
