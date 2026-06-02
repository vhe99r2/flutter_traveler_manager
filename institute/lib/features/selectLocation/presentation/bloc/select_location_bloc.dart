import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'select_location_event.dart';
part 'select_location_state.dart';

class SelectLocationBloc extends Bloc<SelectLocationEvent, SelectLocationState> {
  SelectLocationBloc() : super(SelectLocationInitial()) {
    on<SelectLocationEvent>((event, emit) {
      // TODO: implement event handler
    });
  }
}
