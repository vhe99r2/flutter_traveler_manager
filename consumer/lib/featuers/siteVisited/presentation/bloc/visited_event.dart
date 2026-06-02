part of 'visited_bloc.dart';

@immutable
sealed class VisitedEvent {}

class LoadVisitedSitesEvent extends VisitedEvent {
  LoadVisitedSitesEvent();
}