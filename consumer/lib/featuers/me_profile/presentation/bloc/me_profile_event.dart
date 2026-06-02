part of 'me_profile_bloc.dart';

@immutable
sealed class MeProfileEvent {}
class GetOrganizationDataEvent extends MeProfileEvent {}
class GetUserProfileDataEvent extends MeProfileEvent {}