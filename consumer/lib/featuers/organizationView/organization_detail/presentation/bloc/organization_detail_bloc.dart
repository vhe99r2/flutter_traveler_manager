import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tmo/core/error/failures.dart';
import 'package:tmo/featuers/organizationView/organization_detail/domain/usecases/get_organization_detail_usecases.dart';
import 'package:tmo/featuers/organizationView/organization_detail/domain/usecases/follow_organization_detail_usercases.dart';
import 'package:tmo/featuers/organizationView/organization_detail/presentation/bloc/organization_detail_event.dart';
import 'package:tmo/featuers/organizationView/organization_detail/presentation/bloc/organization_detail_state.dart';
import 'package:tmo/featuers/organizationView/organizations_item/data/models/organizations_user/OrganizationsItemDataItems.dart';

import 'package:flutter/cupertino.dart';
import 'package:tmo/core/constant/strings.dart';
import 'package:tmo/featuers/explore/domain/use_cases/check_payment_status_usecase.dart';
import 'package:tmo/featuers/explore/domain/use_cases/get_current_location_use_case.dart';
import 'package:tmo/featuers/explore/domain/use_cases/get_default_location_use_case.dart';
import 'package:tmo/featuers/siteMapPreview/domain/usecase/get_Site_preview_by_id_usecase.dart';

class OrganizationDetailBloc
    extends Bloc<OrganizationDetailEvent, OrganizationDetailState> {
  bool isGrid = true;
  final GetOrganizationDetailUsecase getOrganizationDetailUsecase;
  final FollowOrganizationDetailUsecase followOrganizationDetailUsecase;
  final CheckPaymentStatusUseCase _checkPaymentStatusUseCase;
  final GetSitePreviewUseCase _getSitePreviewUseCase;
  final GetCurrentLocationUseCase _getCurrentLocationUseCase;
  final GetDefaultLocationUseCase _getDefaultLocationUseCase;

  List<String> userConnected = [];
  String? editItem;
  OrganizationsItemDataItem? organizationsitem;

  OrganizationDetailBloc(
      this.getOrganizationDetailUsecase, 
      this.followOrganizationDetailUsecase,
      this._checkPaymentStatusUseCase,
      this._getSitePreviewUseCase,
      this._getCurrentLocationUseCase,
      this._getDefaultLocationUseCase)
      : super(OrganizationDetailInitial()) {
    on<GetOrganizationDetailEvent>(onGetOrganizationDetail);
    on<FlllowOrganizationEvent>(onFlllowOrganizationDetail);
    on<OrganizationSiteDeeplinkEvent>(_onOrganizationSiteDeeplink);
    on<CheckPaymentStatusOfSiteListEvent>(_onCheckPaymentStatusOfSiteList);
    on<OrganizationGetDefaultLocation>(_onFetchDefaultLocation);
    on<OrganizationFetchCurrentLocationEvent>(_onFetchCurrentLocation);

    on<ToggleViewEvent>((event, emit) {
      emit(OrganizationDetailUpdated(isGrid: isGrid, selectedFiles: []));
    });
  }
  onGetOrganizationDetail(GetOrganizationDetailEvent event,
      Emitter<OrganizationDetailState> emit) async {
    try {
      // emit(OrganizationDetailLoading());
      final result = await getOrganizationDetailUsecase(
          GetOrganizationDetailParams(organizationId: event.organizationId));
      result.fold(
        (failure) => emit(OrganizationDetailFailure(
          failure,
        )),
        (user) => emit(
            AddOrganizationDetailSuccess(organizationDetailData: user.data)),
      );
    } catch (e) {
      print("error  ${e.toString()}");
      emit(OrganizationDetailFailure(
          ExceptionFailure("Something went wrong. Please try again.")));
    }
  }

  onFlllowOrganizationDetail(FlllowOrganizationEvent event,
      Emitter<OrganizationDetailState> emit) async {
    try {
      emit(OrganizationDetailLoading());
      final result = await followOrganizationDetailUsecase(
          FollowOrganizationDetailParams(
              orgId: event.orgId, follow: event.follow ? "true" : "false"));
      result.fold(
        (failure) => emit(OrganizationDetailFailure(
          failure,
        )),
        (user) =>
            emit(OrganizationFollowSuccess(messageSuccess: user.message ?? "")),
      );
    } catch (e) {
      print("error  ${e.toString()}");
      emit(MediaFailure(
          ExceptionFailure("Something went wrong. Please try again.")));
    }
  }

  void _onOrganizationSiteDeeplink(OrganizationSiteDeeplinkEvent event, Emitter<OrganizationDetailState> emit) async {
    try {
      final siteId = int.tryParse(event.siteId) ?? 0;
      emit(OrganizationDetailLoading());
      final result = await _getSitePreviewUseCase(siteId);
      result.fold(
            (failure) => emit(OrganizationDetailFailure(failure)),
            (user) {
          if (user.data.items?.isNotEmpty ?? false) {
            emit(OrganizationSitePreviewByDeeplinkState(user.data.items!.first));
          } else {
            emit(OrganizationDetailFailure(ExceptionFailure("Site not found")));
          }
        },
      );
    } catch (e) {
      debugPrint(e.toString());
      emit(OrganizationDetailFailure(ExceptionFailure(unKnowErrorMessage)));
    }
  }

  void _onCheckPaymentStatusOfSiteList(CheckPaymentStatusOfSiteListEvent event, Emitter<OrganizationDetailState> emit) async {
    if (event.item.isFree == 1) {
      emit(OrganizationFreeSiteState(event.item));
      return;
    }

    try {
      emit(OrganizationDetailLoading());
      final result = await _checkPaymentStatusUseCase(event.params);
      result.fold(
            (failure) => emit(OrganizationDetailFailure(failure)),
            (user) {
          emit(OrganizationCheckPaymentStatusState(user, event.item));
        },
      );
    } catch (e) {
      debugPrint(e.toString());
      emit(OrganizationDetailFailure(ExceptionFailure(unKnowErrorMessage)));
    }
  }

  void _onFetchDefaultLocation(OrganizationGetDefaultLocation event, Emitter<OrganizationDetailState> emit) async {
    try {
      emit(OrganizationDetailLoading());
      final result = await _getDefaultLocationUseCase();
      result.fold(
            (failure) => emit(OrganizationDetailFailure(failure)),
            (position) {
          emit(OrganizationGetDefaultLocationSuccessState(position.data!));
        },
      );
    } catch (e) {
      emit(OrganizationDetailFailure(CacheFailure()));
    }
  }

  void _onFetchCurrentLocation(OrganizationFetchCurrentLocationEvent event, Emitter<OrganizationDetailState> emit) async {
    try {
      emit(OrganizationDetailLoading());
      final result = await _getCurrentLocationUseCase();
      result.fold(
            (failure) => emit(OrganizationDetailFailure(failure)),
            (position) {
          emit(OrganizationFetchCurrentLocationState(position));
        },
      );
    } catch (e) {
      emit(OrganizationDetailFailure(CacheFailure()));
    }
  }
}
