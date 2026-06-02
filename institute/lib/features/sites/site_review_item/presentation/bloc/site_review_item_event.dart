part of 'site_review_item_bloc.dart';

abstract class SiteReviewItemEvent extends Equatable {
  const SiteReviewItemEvent();
  @override
  List<Object> get props => [];
}

class SiteListGetDataEvent extends SiteReviewItemEvent {
  const SiteListGetDataEvent();
}

class SiteDeleteDataEvent extends SiteReviewItemEvent {
  final String id;
  const SiteDeleteDataEvent(this.id);
}

// class SitUpdateStatusDataEvent extends SiteReviewItemEvent {
//   final String id;
//   final SitePublishRequest request;
//   const SitUpdateStatusDataEvent(this.id, this.request);
// }
class SitUpdateStatusDataEvent extends SiteReviewItemEvent {
  final String id;
  final SitePublishRequest request;

  const SitUpdateStatusDataEvent(this.id, this.request);

  @override
  List<Object> get props => [id, request];
}