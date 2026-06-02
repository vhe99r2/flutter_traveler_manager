part of 'site_visitor_bloc.dart';

@immutable
sealed class SiteVisitorState {}

final class SiteVisitorInitial extends SiteVisitorState {}
final class SiteVisitorLoading extends SiteVisitorState {}

class GetSiteVisitorSuccess extends SiteVisitorState {
  final SiteVisitorResponse response;
  GetSiteVisitorSuccess(this.response);
  @override
  List<Object?> get props => [response];
}

class SiteVisitorFailure extends SiteVisitorState {
  final Failure failure;

  SiteVisitorFailure(this.failure);

  @override
  List<Object?> get props => [failure];
}
