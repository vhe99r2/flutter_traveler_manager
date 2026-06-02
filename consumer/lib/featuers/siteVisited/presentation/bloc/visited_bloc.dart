import 'package:bloc/bloc.dart';
import 'package:flutter/cupertino.dart';
import 'package:tmo/featuers/favorites/domain/use_cases/get_favourites_usecase.dart';
import 'package:tmo/featuers/siteVisited/domain/use_cases/get_visited_usecase.dart';

import '../../../explore/data/models/tmo_site_near_by_items.dart';

part 'visited_event.dart';
part 'visited_state.dart';

class VisitedBloc extends Bloc<VisitedEvent, VisitedState> {
  
  final GetVisitedUsecase getVisitedUsecase;
  int pageSize = 10;
  String search = "";
  int totalPage = 1;
  int currentPage = 1;

  VisitedBloc(this.getVisitedUsecase) : super(VisitedInitial()) {
    on<LoadVisitedSitesEvent>(onGetFavourits);
  }
  void onGetFavourits(LoadVisitedSitesEvent event, Emitter<VisitedState> emit) async {
    try {
      emit(VisitedLoading());
      final result = await getVisitedUsecase(GetVisitedParams(page:currentPage.toString(), limit: pageSize.toString(),search: search));
      result.fold(
            (failure) => emit(VisitedError(failure.toString())),
            (user){ emit(VisitedLoaded(user.data!.items??[]));
            totalPage = user.data!.meta?.totalPages?.toInt() ?? 0;
            currentPage = user.data!.meta?.currentPage?.toInt() ?? 0;
              },
      );
    } catch (e) {
      emit(VisitedError(e.toString()));
    }
  }
}