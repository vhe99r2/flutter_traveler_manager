part of 'organization_bloc.dart';

@immutable
sealed class OrganizationEvent {}

class GetOrganizationDataEvent extends OrganizationEvent {}
class GetUserProfileDataEvent extends OrganizationEvent {}