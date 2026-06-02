part of 'favourites_bloc.dart';

@immutable
sealed class FavouritesState {}

final class FavouritesInitial extends FavouritesState {}

class FavouritesLoading extends FavouritesState {}

class FavouritesLoaded extends FavouritesState {
  final List<TmoSiteNearByItems> sites;
  FavouritesLoaded(this.sites);
}

class FavouritesError extends FavouritesState {
  final String message;
  FavouritesError(this.message);
}
