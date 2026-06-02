import 'package:bloc/bloc.dart';
import 'package:flutter/cupertino.dart';
import 'package:geolocator/geolocator.dart';
import 'package:meta/meta.dart';
import 'package:tmo/core/usecases/usecase.dart';
import 'package:tmo/featuers/notification_list/domain/usecase/get_notification_list_usecase.dart';

import '../../../../core/constant/strings.dart';
import '../../../../core/error/failures.dart';
import '../../../explore/data/models/defaulte_location/defaulte_location_data.dart';
import '../../../explore/data/models/ticket_invite_response.dart';
import '../../../explore/data/models/tmo_site_near_by_items.dart';
import '../../../explore/domain/use_cases/check_payment_status_usecase.dart';
import '../../../explore/domain/use_cases/get_current_location_use_case.dart';
import '../../../explore/domain/use_cases/get_default_location_use_case.dart';
import '../../../siteMapPreview/domain/usecase/get_Site_preview_by_id_usecase.dart';
import '../../data/model/notification_list_data.dart';

part 'notification_list_event.dart';
part 'notification_list_state.dart';

class NotificationListBloc extends Bloc<NotificationListEvent, NotificationListState> {
  int totalPage = 1;
  int currentPage = 1;
  final GetNotificationListUsecase _getNotificationListUsecase;
  final CheckPaymentStatusUseCase _checkPaymentStatusUseCase;
  final  GetSitePreviewUseCase _getSitePreviewUseCase;
  final GetCurrentLocationUseCase _getCurrentLocationUseCase;
  final GetDefaultLocationUseCase _getDefaultLocationUseCase;
  NotificationListBloc(this._getNotificationListUsecase,this._checkPaymentStatusUseCase,this._getSitePreviewUseCase,this._getCurrentLocationUseCase,this._getDefaultLocationUseCase) : super(NotificationListInitial()) {
    on<NotificationListEvent>((event, emit) {
      // TODO: implement event handler
    });
    on<GetNotificationListEvent>(_onGetNotificationList);
    on<NotificationSiteDeeplinkEvent>(_onNotificationSiteDeeplink);
    on<CheckPaymentStatusOfSiteListEvent>(_onCheckPaymentStatusOfSiteList);
    on<NotificationGetDefaultLocation>(_onFetchDefaultLocation);
    on<NotificationFetchCurrentLocationEvent>(_onFetchCurrentLocation);
  }



  void _onFetchDefaultLocation(
      NotificationGetDefaultLocation event,
      Emitter<NotificationListState> emit) async {
    try {
      emit(NotificationListLoading());
      final result = await _getDefaultLocationUseCase();
      result.fold(
            (failure) => emit(GetNitificationListFail(failure)),
            (position) {
          emit(NotificationGetDefaultLocationSuccessState(position.data!));
        },
      );
    } catch (e) {
      emit(GetNitificationListFail(CacheFailure()));
    }
  }

  void _onGetNotificationList(
      GetNotificationListEvent event, Emitter<NotificationListState> emit) async {
    try {
      emit(NotificationListLoading());
      final result = await _getNotificationListUsecase(NoParams());
      result.fold(
            (failure) => emit(GetNitificationListFail(failure)),
            (user) {
          emit(GetNitificationListSuccess(user.data!));

        },
      );
    } catch (e) {
      debugPrint(e.toString());
      emit(GetNitificationListFail(ExceptionFailure(unKnowErrorMessage)));
    }
  }


  void _onNotificationSiteDeeplink(
      NotificationSiteDeeplinkEvent event, Emitter<NotificationListState> emit) async {
    try {

      final siteId = int.tryParse(event.siteId) ?? 0;
      emit(NotificationListLoading());
      final result = await _getSitePreviewUseCase(siteId);
      result.fold(
            (failure) => emit(GetNitificationListFail(failure)),
            (user) {
          emit(NotificationSitePreviewByDeeplinkState(user.data.items!.first));

        },
      );
    } catch (e) {
      debugPrint(e.toString());
      emit(GetNitificationListFail(ExceptionFailure(unKnowErrorMessage)));
    }
  }


  void _onCheckPaymentStatusOfSiteList(
      CheckPaymentStatusOfSiteListEvent event, Emitter<NotificationListState> emit) async {
    print("Free site check---${event.item.isFree} ");
    if (event.item.isFree == 1) {
      // If site is free, emit a state that will directly open the preview modal
      emit(NotificationFreeSiteState(event.item));
      return;
    }

    try {
      emit(NotificationListLoading());
      final result = await _checkPaymentStatusUseCase(event.params);
      result.fold(
            (failure) => emit(GetNitificationListFail(failure)),
            (user) {
          emit(NotificationCheckPaymentStatusState(user,event.item));
        },
      );
    } catch (e) {
      debugPrint(e.toString());
      emit(GetNitificationListFail(ExceptionFailure(unKnowErrorMessage)));
    }
  }

  void _onFetchCurrentLocation(
      NotificationFetchCurrentLocationEvent event,
      Emitter<NotificationListState> emit) async {
    try {
      emit(NotificationListLoading());
      final result = await _getCurrentLocationUseCase();
      result.fold(
            (failure) => emit(GetNitificationListFail(failure)),
            (position) {
          emit(NoticationFetchCurrentLocationState(position));
        },
      );
    } catch (e) {
      emit(GetNitificationListFail(CacheFailure()));
    }
  }
}
