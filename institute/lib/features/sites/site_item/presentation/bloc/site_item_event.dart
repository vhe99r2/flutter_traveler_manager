part of 'site_item_bloc.dart';

abstract class SiteItemEvent extends Equatable {
  const SiteItemEvent();
  @override
  List<Object> get props => [];
}

class SiteListGetDataEvent extends SiteItemEvent {
  const SiteListGetDataEvent();
}

class SiteDeleteDataEvent extends SiteItemEvent {
  final String id;
  const SiteDeleteDataEvent(this.id);
}
class GetCurrentLocationItemEvent extends SiteItemEvent {}

class DuplicateSiteDataEvent extends SiteItemEvent {
  final String id;
  const DuplicateSiteDataEvent(this.id);
}


class CheckAccessPlanEvent extends SiteItemEvent {
  final int index;
  const CheckAccessPlanEvent(this.index);
}


class UpdateSiteMessageEvent extends SiteItemEvent {
  UpdateSiteMessageEvent(this.param);

  final CreateSiteParams param;
}

// class SitUpdateStatusDataEvent extends SiteItemEvent {
//   final String id;
//   const SitUpdateStatusDataEvent(this.id);
// }
class SitUpdateStatusDataEvent extends SiteItemEvent {
  final String id;
  final int adultPrice;
  final int childPrice;
  final bool isFree;

  const SitUpdateStatusDataEvent({
    required this.id,
    required this.adultPrice,
    required this.childPrice,
    required this.isFree,
  });

  @override
  List<Object> get props => [id, adultPrice, childPrice];
}


