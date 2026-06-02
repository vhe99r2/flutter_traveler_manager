import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tmo/core/error/failures.dart';
import 'package:tmo/featuers/home_Invitations/domain/usecases/accept_reject_usercases.dart';
import 'package:tmo/featuers/home_Invitations/domain/usecases/get_travelers_usecases.dart';
import 'package:tmo/featuers/home_Invitations/presentation/bloc/home_invitations_event.dart';
import 'package:tmo/featuers/home_Invitations/presentation/bloc/travelers_item_state.dart';

class HomeInvitationsBloc
    extends Bloc<HomeInvitationsEvent, HomeInvitationsState> {
  bool isGrid = true;
  final GetHomeInvitationsUsecase getHomeInvitationsUsecase;
  final AcceptRejectHomeInvitationsUsecase acceptRejectHomeInvitationsUsecase;
  String? editItem;
  int pageSize = 10;
  int totalPage = 1;
  int currentPage = 1;

  HomeInvitationsBloc(
      this.getHomeInvitationsUsecase, this.acceptRejectHomeInvitationsUsecase)
      : super(HomeInvitationsInitial()) {
    on<GetHomeInvitationsEvent>(onGetHomeInvitations);
    on<AcceptRejectEvent>(onAcceptRejectHomeInvitations);
    on<AddFileEvent>((event, emit) {
      emit(HomeInvitationsUpdated(
          isGrid: isGrid, selectedFiles: [event.newFile]));
    });

    on<RemoveFileEvent>((event, emit) {});
    on<ToggleViewEvent>((event, emit) {
      emit(HomeInvitationsUpdated(isGrid: isGrid, selectedFiles: []));
    });
  }
  onGetHomeInvitations(
      GetHomeInvitationsEvent event, Emitter<HomeInvitationsState> emit) async {
    try {
      emit(HomeInvitationsLoading());
      final result = await getHomeInvitationsUsecase(event.invitationsParams);
      result.fold(
          (failure) => emit(HomeInvitationsFailure(
                failure,
              )), (user) {
        totalPage = user.data?.meta?.totalPages ?? 0;
        currentPage = user.data?.meta?.currentPage ?? 0;
        emit(GetHomeInvitationsSuccess(getHomeInvitationsResponse: user));
      });
    } catch (e) {
      print("error  ${e.toString()}");
      emit(HomeInvitationsFailure(
          ExceptionFailure("Something went wrong. Please try again.")));
    }
  }

  onAcceptRejectHomeInvitations(
      AcceptRejectEvent event, Emitter<HomeInvitationsState> emit) async {
    try {
      emit(HomeInvitationsLoading());
      final result =
          await acceptRejectHomeInvitationsUsecase(event.acceptRejectEvent);
      result.fold(
        (failure) => emit(HomeInvitationsFailure(
          failure,
        )),
        (user) =>
            emit(AcceptRejectHomeInvitationsSuccess(connectionResponse: user)),
      );
    } catch (e) {
      print("error  ${e.toString()}");
      emit(MediaFailure(
          ExceptionFailure("Something went wrong. Please try again.")));
    }
  }
}
