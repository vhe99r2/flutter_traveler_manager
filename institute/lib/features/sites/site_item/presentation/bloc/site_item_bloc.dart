import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:tmo_institution/features/sites/site_create/data/models/CreateSiteParams.dart';
import 'package:tmo_institution/features/sites/site_item/presentation/bloc/site_item_state.dart';
import 'package:tmo_institution/features/sites/site_message/domain/usecases/update_usecases.dart';
import '../../../../../core/constant/strings.dart';
import '../../../../../core/error/failures.dart';
import '../../../../collection/collection_item/domain/usecases/check_plan_access_usecase.dart';
import '../../../../direction/presentation/bloc/direction_screen_bloc.dart';
import '../../../../explore/domain/use_cases/get_current_location_use_case.dart';
import '../../../site_review_item/data/models/site_publish_request.dart';
import '../../../site_review_item/domain/usecases/UpdateTmoSiteStatusUsecase.dart';
import '../../domain/usecases/delete_site_list_item_usecase.dart';
import '../../domain/usecases/duplicate_site_create_usecase.dart';
import '../../domain/usecases/get_site_list_usecase.dart';
part 'site_item_event.dart';


class SiteItemBloc extends Bloc<SiteItemEvent, SiteItemState> {
  final GetSiteListUsecase _SiteListUsecase;
  final DeleteSiteListItemUsecase _deleteSiteListItemUsecase;
  final DuplicateSiteCreateUseCase _duplicateSiteCreateUseCase;
  final UpdateSiteMessageUsecase updateSiteMessageUsecase;
  final UpdateTmoSiteStatusUseCase updateTmoSiteStatusUseCase;
  final GetCurrentLocationUseCase getCurrentLocationUseCase;
  final CheckPlanAccessUsecase _checkPlanAccessUsecase;

  int totalPage = 1;
  int currentPage = 1;
  int totalCount = 0;
  int pageSize = 10;
  String search = "";
  String startDate = "";
  LatLng currentLatLng = LatLng(0, 0);
  String endData = "";
  String organization = "";
  String sortBy = "";
  String sortOrder = "";

  bool isGrid = true;

  SiteItemBloc(this._SiteListUsecase, this._deleteSiteListItemUsecase,
      this._duplicateSiteCreateUseCase, this.updateSiteMessageUsecase, this.updateTmoSiteStatusUseCase,this.
  getCurrentLocationUseCase,this._checkPlanAccessUsecase)
      : super(SiteItemInitial()) {
    on<SiteItemEvent>((event, emit) {});

    on<SiteListGetDataEvent>((event, emit) async {
      try {
        // if (currentPage == 1) {
        emit(SiteItemListLoading());
        // }
        final result = await _SiteListUsecase(SiteListParams(
            page: currentPage,
            pageSize: pageSize,
            search: search,
            sortBy: sortBy,
            sortOrder: sortOrder,
            latitude: currentLatLng.latitude,
            longitude: currentLatLng.longitude
        ));
        result.fold(
          (failure) => emit(SiteItemListFail(failure)),
          (user) {
            emit(SiteItemListSuccess(user.data!.items!));
            totalPage = user.data!.meta?.totalPages?.toInt() ?? 0;
            currentPage = user.data!.meta?.currentPage?.toInt() ?? 0;
            totalCount = user.data!.meta?.totalItems?.toInt() ?? 0; // Store total count
          },
        );
      } catch (e) {
        debugPrint(e.toString());
        emit(SiteItemListFail(ExceptionFailure(unKnowErrorMessage)));
      }
    });

    on<CheckAccessPlanEvent>((event, emit) async {
      try {
        emit(SiteItemListLoading());
        final result = await _checkPlanAccessUsecase("CREATE_SITE");
        result.fold(
              (failure) => emit(SiteItemListFail(failure)),
              (user) {
            emit(CheckAccessPlanSiteSuccess(user.data?.status??false,event.index));
          },
        );
      } catch (e) {
        emit(SiteItemListFail(
            ExceptionFailure("Something went wrong. Please try again.")));
      }
    });

    on<SiteDeleteDataEvent>((event, emit) async {
      try {
        emit(SiteItemListLoading());
        final result = await _deleteSiteListItemUsecase(event.id);
        result.fold(
          (failure) => emit(SiteItemListFail(failure)),
          (user) {
            emit(DeleteItemListSuccess(user));
          },
        );
      } catch (e) {
        debugPrint(e.toString());
        emit(SiteItemListFail(ExceptionFailure(unKnowErrorMessage)));
      }
    });

    on<DuplicateSiteDataEvent>((event, emit) async {
      try {
        emit(SiteItemListLoading());
        final result = await _duplicateSiteCreateUseCase(event.id);
        result.fold(
          (failure) => emit(SiteItemListFail(failure)),
          (user) {
            emit(CreateDuplicateSiteSuccess(user));
          },
        );
      } catch (e) {
        debugPrint(e.toString());
        emit(SiteItemListFail(ExceptionFailure(unKnowErrorMessage)));
      }
    });
    on<UpdateSiteMessageEvent>(onUpdateSiteData);
    on<SitUpdateStatusDataEvent>(onUpdateSiteStatusPauseData);
    on<GetCurrentLocationItemEvent>(onFetchCurrentLocation);
  }
  onUpdateSiteData(
      UpdateSiteMessageEvent event, Emitter<SiteItemState> emit) async {
    try {
      emit(SiteItemListLoading());
      final result = await updateSiteMessageUsecase(event.param);
      result.fold(
        (failure) => emit(SiteItemListFail(
          failure,
        )),
        (user) => emit(SiteMessageUpdateDataSuccess(user.data)),
      );
    } catch (e) {
      print("error  ${e.toString()}");
      emit(SiteItemListFail(
          ExceptionFailure("Something went wrong. Please try again.")));
    }
  }

  onUpdateSiteStatusPauseData(
      SitUpdateStatusDataEvent event, Emitter<SiteItemState> emit) async {
    try {
      emit(SiteItemListLoading());
      // final result = await updateTmoSiteStatusUseCase(SiteStatusUpdateParams(id: event.id, status: "pause"));
      final request = SitePublishRequest(
        statusType: 2, // 2 for pause
        adultPrice: event.adultPrice,
        childPrice: event.childPrice,
        isFree: event.isFree
      );
      final result = await updateTmoSiteStatusUseCase(
        SiteStatusUpdateParams(
          id: event.id,
          request: request,
        ),
      );
      result.fold(
            (failure) => emit(SiteItemListFail(
          failure,
        )),
            (user) => emit(UpdateSiteStatusSuccess(user)),
      );
    } catch (e) {
      print("error  ${e.toString()}");
      emit(SiteItemListFail(
          ExceptionFailure("Something went wrong. Please try again.")));
    }
  }

  void onFetchCurrentLocation(
      GetCurrentLocationItemEvent event, Emitter<SiteItemState> emit) async {
    try {
      emit(SiteItemListLoading());
      final result = await getCurrentLocationUseCase();
      result.fold(
            (failure) => emit(SiteItemListFail(failure)),
            (position) {
           currentLatLng = LatLng(position.latitude, position.longitude);
          emit(GetCurrentLocationItemState(
              LatLng(position.latitude, position.longitude)));
        },
      );
    } catch (e) {
      debugPrint(e.toString());
      emit(SiteItemListFail(ExceptionFailure(e.toString())));
    }
  }
}
