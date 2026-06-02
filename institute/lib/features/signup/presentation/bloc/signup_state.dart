part of 'signup_bloc.dart';

@immutable
sealed class SignupState {}

final class SignupInitial extends SignupState {
  @override
  List<Object> get props => [];
}
class SignupLoading extends SignupState {
  @override
  List<Object> get props => [];
}

class UserCreate extends SignupState {
  final SignupResponse user;
  UserCreate(this.user);
  @override
  List<Object> get props => [user];
}

class SignupCreateFail extends SignupState {
  final Failure failure;
  SignupCreateFail(this.failure);
  @override
  List<Object> get props => [failure];
}

class GetPrimaryUseOfAppSuccess extends SignupState{
  final PrimaryUseOfAppResponse primaryUseOfAppResponse;
  GetPrimaryUseOfAppSuccess(this.primaryUseOfAppResponse);
}
class GetOrganizationSizeSuccess extends SignupState{
final CompanySizeData companySizeData;
GetOrganizationSizeSuccess(this.companySizeData);

}
class GetOrganizationCollectionSizeSuccess extends SignupState{
 final CollectionSizeData collectionSizeData;
 GetOrganizationCollectionSizeSuccess(this.collectionSizeData);
}
class GetYourRoleSuccess extends SignupState{
 final YourRoleData yourRoleData;
 GetYourRoleSuccess(this.yourRoleData);
}

class GetOrganizationTypeSuccess extends SignupState{
  final OrganizationTypeData yourRoleData;
  GetOrganizationTypeSuccess(this.yourRoleData);
}