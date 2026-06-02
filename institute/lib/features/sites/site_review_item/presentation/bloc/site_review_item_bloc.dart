import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:tmo_institution/features/sites/site_item/data/models/TmoSiteDataItems.dart';
import 'package:tmo_institution/features/sites/site_review_item/presentation/bloc/site_review_item_state.dart';
import '../../../../../core/constant/strings.dart';
import '../../../../../core/error/failures.dart';
import '../../data/models/site_publish_request.dart';
import '../../domain/usecases/UpdateTmoSiteStatusUsecase.dart';
import '../../domain/usecases/get_review_site_list_usecase.dart';

part 'site_review_item_event.dart';

class SiteReviewItemBloc
    extends Bloc<SiteReviewItemEvent, SiteReviewItemState> {
  final GetReviewSiteListUsecase siteListUsecase;
  final UpdateTmoSiteStatusUseCase siteStatusUseCase;

  TmoSiteDataItems? paramsObj;

  SiteReviewItemBloc({
    required this.siteListUsecase,
    required this.siteStatusUseCase
  }) : super(SiteReviewItemInitial()) {
    on<SiteReviewItemEvent>((event, emit) {});
    on<SitUpdateStatusDataEvent>(_updateStatusItemData);

    on<SiteListGetDataEvent>((event, emit) async {
      try {
        emit(SiteReviewItemListLoading());
        // final result = await _SiteListUsecase(SiteListParams(
        //     page: currentPage,
        //     pageSize: pageSize,
        //     search: search,
        //     startDate: startDate,
        //     endData: endData,
        //     sortBy: sortBy,
        //     sortOrder: sortOrder));
        // result.fold(
        //   (failure) => emit(SiteReviewItemListFail(failure)),
        //   (user) {
        //     emit(SiteReviewItemListSuccess(user.data!.items!));
        //     totalPage = user.data!.meta?.totalPages?.toInt() ?? 0;
        //     currentPage = user.data!.meta?.currentPage?.toInt() ?? 0;
        //   },
        // );
      } catch (e) {
        debugPrint(e.toString());
        emit(SiteReviewItemListFail(ExceptionFailure(unKnowErrorMessage)));
      }
    });
  }
  void _updateStatusItemData(SitUpdateStatusDataEvent event, Emitter<SiteReviewItemState> emit) async {
    try {
      emit(SiteReviewItemListLoading());
      final result = await siteStatusUseCase(SiteStatusUpdateParams(id: event.id, request: event.request));
      result.fold(
            (failure) => emit(SiteReviewItemListFail(
          failure,
        )),
            (user) {
          emit(UpdateStatusItemSuccess(user));
        },
      );
    } catch (e) {
      print("error  ${e.toString()}");
      emit(SiteReviewItemListFail(
          ExceptionFailure("Something went wrong. Please try again.")));
    }

  }
}
