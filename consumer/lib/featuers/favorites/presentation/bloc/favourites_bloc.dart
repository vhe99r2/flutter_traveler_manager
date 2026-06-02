import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:tmo/featuers/explore/data/models/tmo_site_near_by_items.dart';
import 'package:tmo/featuers/favorites/domain/use_cases/get_favourites_usecase.dart';

part 'favourites_event.dart';
part 'favourites_state.dart';

class FavouritesBloc extends Bloc<FavouritesEvent, FavouritesState> {
  
  final GetFavouritesUsecase getFavouritesUsecase;
  int pageSize = 10;
  String search = "";
  int totalPage = 1;
  int currentPage = 1;

  FavouritesBloc(this.getFavouritesUsecase) : super(FavouritesInitial()) {
    on<LoadFavoriteSites>(onGetFavourits);
  }
  void onGetFavourits(LoadFavoriteSites event, Emitter<FavouritesState> emit) async {
    try {
      emit(FavouritesLoading());
      final result = await getFavouritesUsecase(GetFavouritesParams(page:currentPage.toString(), limit: pageSize.toString(),search: search));
      result.fold(
            (failure) => emit(FavouritesError(failure.toString())),
            (user){ emit(FavouritesLoaded(user.data!.items??[]));
            totalPage = user.data!.meta?.totalPages?.toInt() ?? 0;
            currentPage = user.data!.meta?.currentPage?.toInt() ?? 0;
              },
      );
    } catch (e) {
      emit(FavouritesError(e.toString()));
    }
  }
}