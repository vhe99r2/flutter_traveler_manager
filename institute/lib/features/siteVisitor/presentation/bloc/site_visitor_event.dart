part of 'site_visitor_bloc.dart';

@immutable
sealed class SiteVisitorEvent {}

class GetSiteVisitorEvent extends SiteVisitorEvent {
  GetSiteVisitorEvent();
  @override
  List<Object?> get props => [];
}