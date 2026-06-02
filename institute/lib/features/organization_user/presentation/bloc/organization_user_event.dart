import 'package:tmo_institution/features/organization_user/domain/use_cases/create_organization_user_usecase.dart';

sealed class OrganizationUserEvent {}

class OrganizationUserGetDataEvent extends OrganizationUserEvent {
  OrganizationUserGetDataEvent();
}



class OrganizationUserAdminModulesGetDataEvent extends OrganizationUserEvent {
  OrganizationUserAdminModulesGetDataEvent();
}

class CheckAccessPlanEvent extends OrganizationUserEvent {
   CheckAccessPlanEvent();
}


class DeleteOrganizationUserEvent extends OrganizationUserEvent {
  final int deleteId;
  DeleteOrganizationUserEvent(this.deleteId);
}
class UpdateOrganizationUserEvent extends OrganizationUserEvent {
  final CreateOrganizationUserParams params;
  final int updateId;

   UpdateOrganizationUserEvent(this.params, this.updateId);

  @override
  List<Object> get props => [params, updateId];
}
