import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:tmo_institution/core/usecases/usecase.dart';
import 'package:tmo_institution/features/siteVisitor/domain/use_cases/get_site_visitor_usecases.dart';

import '../../../../core/error/failures.dart';
import '../../data/models/site_visitor_response.dart';


part 'site_visitor_event.dart';
part 'site_visitor_state.dart';

class SiteVisitorBloc extends Bloc<SiteVisitorEvent, SiteVisitorState> {
  final GetSiteVisitorUsecases getSiteVisitorUsecases;
  int pageSize = 10;
  String search = "";
  int totalPage = 1;
  int currentPage = 1;
  SiteVisitorBloc({ required this.getSiteVisitorUsecases}) : super(SiteVisitorInitial()) {
    on<SiteVisitorEvent>((event, emit) {
      // TODO: implement event handler
    });
    on<GetSiteVisitorEvent>(onGetSiteSelectMediaDetail);
  }


  void onGetSiteSelectMediaDetail(GetSiteVisitorEvent event,
      Emitter<SiteVisitorState> emit) async {
    try {
      emit(SiteVisitorLoading());
      final result = await getSiteVisitorUsecases(SiteVisitorParams(page: currentPage, pageSize: pageSize, search: search));
      result.fold(
            (failure) => emit(SiteVisitorFailure(
          failure,
        )),
            (user) {
          emit(GetSiteVisitorSuccess(user));
          totalPage = user.data!.meta?.totalPages?.toInt() ?? 0;
          currentPage = user.data!.meta?.currentPage?.toInt() ?? 0;
        },
      );
    } catch (e) {
      print("error  ${e.toString()}");
      emit(SiteVisitorFailure(
          ExceptionFailure("Something went wrong. Please try again.")));
    }
  }
}
