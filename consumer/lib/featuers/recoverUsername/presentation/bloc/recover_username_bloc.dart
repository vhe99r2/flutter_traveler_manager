import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'recover_username_event.dart';
part 'recover_username_state.dart';

class RecoverUsernameBloc extends Bloc<RecoverUsernameEvent, RecoverUsernameState> {
  RecoverUsernameBloc() : super(RecoverUsernameInitial()) {
    on<RecoverUsernameEvent>((event, emit) {
      // TODO: implement event handler
    });
  }
}
