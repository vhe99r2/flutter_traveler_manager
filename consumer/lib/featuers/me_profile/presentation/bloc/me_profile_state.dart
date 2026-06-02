part of 'me_profile_bloc.dart';

@immutable
sealed class MeProfileState {}

final class MeProfileInitial extends MeProfileState {}

class MeProfileLoading extends MeProfileState {
  @override
  List<Object> get props => [];
}

final class GetOrganizationDataState extends MeProfileState {
  final ConsumerVerifyData details;
  GetOrganizationDataState(this.details);
}

final class GetUserProfileDataSuccessState extends MeProfileState {
  final ProfileData details;
  GetUserProfileDataSuccessState(this.details);
}


class MeProfileFail extends  MeProfileState {
  final Failure failure;
  MeProfileFail(this.failure);
  @override
  List<Object> get props => [failure];
}
