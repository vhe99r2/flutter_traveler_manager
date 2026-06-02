part of 'visited_bloc.dart';



@immutable
sealed class VisitedState {}

final class VisitedInitial extends VisitedState {}

class VisitedLoading extends VisitedState {}

class VisitedLoaded extends VisitedState {
  final List<TmoSiteNearByItems> sites;
  VisitedLoaded(this.sites);
}

class VisitedError extends VisitedState {
  final String message;
  VisitedError(this.message);
}
