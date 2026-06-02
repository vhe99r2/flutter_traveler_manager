part of 'me_profile_bloc.dart';

@immutable
sealed class MeProfileState {

}

final class MeProfileInitial extends MeProfileState {

}

final class MeProfileLoading extends MeProfileState {

}

final class GetOrganizationDataState extends MeProfileState {
  final OrganizationDetails details;
  GetOrganizationDataState(this.details);
}


class GetProfileDataState extends MeProfileState {
  final ProfileData details;
  GetProfileDataState(this.details);
}

class MeProfileFail extends  MeProfileState {
  final Failure failure;
  MeProfileFail(this.failure);
  @override
  List<Object> get props => [failure];
}
