import 'dart:io';
import 'package:tmo/featuers/explore/data/models/tmo_site_near_by_items.dart';
import 'package:tmo/featuers/explore/domain/use_cases/check_payment_status_usecase.dart';

abstract class OrganizationDetailEvent {}

class ToggleViewEvent extends OrganizationDetailEvent {}

class GetOrganizationDetailEvent extends OrganizationDetailEvent {
  final int organizationId;
  GetOrganizationDetailEvent(this.organizationId);
  @override
  List<Object?> get props => [organizationId];
}

class FlllowOrganizationEvent extends OrganizationDetailEvent {
  final String orgId;
  final bool follow;
  FlllowOrganizationEvent(this.orgId, this.follow);
  @override
  List<Object?> get props => [orgId, follow];
}

class OrganizationSiteDeeplinkEvent extends OrganizationDetailEvent {
  final String siteId;
  OrganizationSiteDeeplinkEvent({required this.siteId});
}

class CheckPaymentStatusOfSiteListEvent extends OrganizationDetailEvent {
  final CheckPaymentStatusParams params;
  final TmoSiteNearByItems item;
  CheckPaymentStatusOfSiteListEvent(this.params, this.item);
}

class OrganizationGetDefaultLocation extends OrganizationDetailEvent {}
class OrganizationFetchCurrentLocationEvent extends OrganizationDetailEvent {}
