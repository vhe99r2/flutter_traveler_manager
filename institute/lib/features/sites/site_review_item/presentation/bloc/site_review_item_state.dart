import 'package:equatable/equatable.dart';
import 'package:tmo_institution/core/error/failures.dart';
import 'package:tmo_institution/features/signup/data/models/user/signup_response.dart';
import 'package:tmo_institution/features/sites/site_item/data/models/TmoSiteDataItems.dart';

abstract class SiteReviewItemState extends Equatable {
  const SiteReviewItemState();

  @override
  List<Object> get props => [];
}

class SiteReviewItemInitial extends SiteReviewItemState {}

final class SiteReviewItemListLoading extends SiteReviewItemState {}

final class SiteReviewItemListSuccess extends SiteReviewItemState {
  final List<TmoSiteDataItems> response;
  const SiteReviewItemListSuccess(this.response);
}

final class DeleteItemListSuccess extends SiteReviewItemState {
  final SignupResponse response;
  const DeleteItemListSuccess(this.response);
}


final class UpdateStatusItemSuccess extends SiteReviewItemState {
  final SignupResponse response;
  const UpdateStatusItemSuccess(this.response);
}
final class SiteReviewItemListFail extends SiteReviewItemState {
  final Failure failure;
  const SiteReviewItemListFail(this.failure);

  @override
  List<Object> get props => [failure];
}
