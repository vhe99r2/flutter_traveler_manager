part of 'specific_users_bloc.dart';

@immutable
sealed class SpecificUsersState {}

final class SpecificUsersInitial extends SpecificUsersState {}

final class SpecificUsersLoadingState extends SpecificUsersState {}

class GetSpecificUserSuccessState extends SpecificUsersState {
  final  SpecificUserSearchResponse response;
  GetSpecificUserSuccessState(this.response);
}


class SelectUserSuccessState extends SpecificUsersState {
  final  SpecificUserData data;
  SelectUserSuccessState(this.data);
}
class GetSpecificUserFailureState extends SpecificUsersState {
  final Failure failure;

  GetSpecificUserFailureState(this.failure);

  @override
  List<Object?> get props => [failure];
}

