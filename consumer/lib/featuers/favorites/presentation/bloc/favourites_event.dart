part of 'favourites_bloc.dart';

@immutable
sealed class FavouritesEvent {}

class LoadFavoriteSites extends FavouritesEvent {
  LoadFavoriteSites();
}