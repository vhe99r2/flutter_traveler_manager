import 'dart:io';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tmo/core/error/failures.dart';
import 'package:tmo/featuers/explore/data/models/tmo_site_near_by_items.dart';
import 'package:tmo/featuers/qr_code_scanner/domain/entities/Scan_data.dart';
import 'package:tmo/featuers/qr_code_scanner/domain/usecases/get_qr_code_scanner_site_photo_detail_usecases.dart';
import 'package:tmo/featuers/qr_code_scanner/domain/usecases/get_qr_code_scanner_usecases.dart';
import 'package:tmo/featuers/qr_code_scanner/domain/usecases/remove_qr_code_scanner_usercases.dart';
import 'package:tmo/featuers/qr_code_scanner/domain/usecases/update_qr_code_scanner_usecases.dart';
import 'package:tmo/featuers/qr_code_scanner/presentation/bloc/qr_code_scanner_event.dart';
import 'package:tmo/featuers/qr_code_scanner/presentation/bloc/qr_code_scanner_state.dart';
import 'package:tmo/featuers/sitePreview/domain/use_cases/add_to_visited_site_usecase.dart';
import 'package:tmo/featuers/sitePreview/domain/use_cases/submit_report_content_usecase.dart';

import '../../../organizationView/organization_detail/domain/usecases/follow_organization_detail_usercases.dart';
import '../../../sitePreview/domain/use_cases/add_to_save_photo_usecase.dart';
import '../../../sitePreview/domain/use_cases/submit_rating_usecase.dart';

class QRCodeScannerBloc extends Bloc<QRCodeScannerEvent, QRCodeScannerState> {
  bool isGrid = true;
  final AddQRCodeScannerUsecase addQRCodeScannerUsecase;
  final RemoveQRCodeScannerUsecase removeQRCodeScannerUsecase;
  final GetQRCodeScannerUsecases qrCodeScannerUsecases;
  final GetQrCodeScannerSitePhotoDetailUsecases photoDetailUsecases;
  final FollowOrganizationDetailUsecase _followOrganizationDetailUsecase;
  final SubmitRatingUseCase _submitRatingUseCase;
  final SubmitReportContentUsecase _submitReportContentUsecase;
  final AddToSavePhotoUsecase _addToSavePhotoUsecase;
  final AddToVisitedSiteUsecase _addToVisitedSiteUsecase;

  TmoSiteNearByItems? editItem;
  ScanData? scanData;
  int pageSize = 10;
  String search = "";
  int totalPage = 1;
  int currentPage = 1;

  QRCodeScannerBloc(this.addQRCodeScannerUsecase,
      this.removeQRCodeScannerUsecase,
      this.qrCodeScannerUsecases,
      this.photoDetailUsecases,
      this._followOrganizationDetailUsecase,
      this._submitRatingUseCase,
      this._addToSavePhotoUsecase,
      this._addToVisitedSiteUsecase,
      this._submitReportContentUsecase
      )
      : super(QRCodeScannerInitial()) {
    on<UpdateFilesEvent>(onUpdateQRCodeScanner);
    on<RemoveQRCodeScannerEvent>(onRemoveConnectionQRCodeScanner);
    on<GetQRCodeScannerEvent>(getQRCodeScanner);
    on<SubmitRatingEvent>(_onSubmitRating);
    on<SubmitReportContentEvent>(_onSubmitReportContent);
    on<FollowOrganizationEvent>(onFollowOrganization);
    on<AddToSavePhoto>(onAddToSavePhoto);
    on<AddSiteVisitEvent>(onAddVisitedSite);
    on<AddFileEvent>((event, emit) {
      emit(
          QRCodeScannerUpdated(isGrid: isGrid, selectedFiles: [event.newFile]));
    });

    on<RemoveFileEvent>((event, emit) {});
    on<ToggleViewEvent>((event, emit) {
      emit(QRCodeScannerUpdated(isGrid: isGrid, selectedFiles: []));
    });

    on<GetSitePhotoDetail>((event, emit) async {
      try {
        emit(QRCodeScannerLoading());
        final result = await photoDetailUsecases(
            event.param);
        result.fold(
              (failure) =>
              emit(QRCodeScannerFailure(
                failure,
              )),
              (user) => emit(GetSitePhotoDetailSuccess(response: user)),
        );
      } catch (e) {
        print("error  ${e.toString()}");
        emit(QRCodeScannerFailure(
            ExceptionFailure("Something 00. wrong. Please try again.")));
      }
    });
  }

  Future<void> _onSubmitReportContent(
      SubmitReportContentEvent event,
      Emitter<QRCodeScannerState> emit,
      ) async {
    try {
      emit(QRCodeScannerLoading());
      final result = await _submitReportContentUsecase(event.params!);
      result.fold(
            (failure) => emit(SitePreviewFail(failure)),
            (response) => emit(ReportContentSubmittingSuccessState(response)),
      );
    } catch (e) {
      emit(SitePreviewFail(ExceptionFailure("Failed to submit rating")));
    }
  }
  onUpdateQRCodeScanner(
      UpdateFilesEvent event, Emitter<QRCodeScannerState> emit) async {
    try {
      emit(QRCodeScannerLoading());
      final result = await addQRCodeScannerUsecase(
          AddQRCodeScannerParams(colleactionId: 0));
      result.fold(
        (failure) => emit(QRCodeScannerFailure(
          failure,
        )),
        (user) => emit(AddQRCodeScannerSuccess(addQRCodeScannerResponse: user)),
      );
    } catch (e) {
      print("error  ${e.toString()}");
      emit(QRCodeScannerFailure(
          ExceptionFailure("Something went wrong. Please try again.")));
    }
  }
  Future<void> _onSubmitRating(
      SubmitRatingEvent event,
      Emitter<QRCodeScannerState> emit,
      ) async {
    try {
      emit(QRCodeScannerLoading());
      final result = await _submitRatingUseCase(
        SubmitRatingParams(
          siteId: event.siteId,
          rating: event.rating,
          comments: event.comments,
        ),
      );
      result.fold(
            (failure) => emit(QRCodeScannerFailure(failure)),
            (response) => emit(RatingSubmittedSuccess(response)),
      );
    } catch (e) {
      emit(QRCodeScannerFailure(ExceptionFailure("Failed to submit rating")));
    }
  }
  getQRCodeScanner(
      GetQRCodeScannerEvent event, Emitter<QRCodeScannerState> emit) async {
    try {
      emit(QRCodeScannerLoading());
      final result = await qrCodeScannerUsecases(GetQRCodeScannerParam(
          page: currentPage.toString(),
          limit: pageSize.toString(),
          search: search));
      result.fold(
        (failure) => emit(QRCodeScannerFailure(
          failure,
        )),
        (user) {
          emit(GetQRCodeScannerSuccess(
              connectedQRCodeScannerResponse: user.data!.items!));
          totalPage = user.data?.meta?.totalPages ?? 0;
          currentPage = user.data?.meta?.currentPage ?? 0;
        },
      );
    } catch (e) {
      print("error  ${e.toString()}");
      emit(QRCodeScannerFailure(
          ExceptionFailure("Something went wrong. Please try again.")));
    }
  }

  onRemoveConnectionQRCodeScanner(
      RemoveQRCodeScannerEvent event, Emitter<QRCodeScannerState> emit) async {
    try {
      emit(QRCodeScannerLoading());
      final result = await removeQRCodeScannerUsecase(
          RemoveQRCodeScannerParams(connectionId: event.removeId));
      result.fold(
        (failure) => emit(QRCodeScannerFailure(
          failure,
        )),
        (user) => emit(RemoveConnectionSuccess(qrCodeScannerData: user)),
      );
    } catch (e) {
      print("error  ${e.toString()}");
      emit(MediaFailure(
          ExceptionFailure("Something went wrong. Please try again.")));
    }
  }
  void onFollowOrganization(
      FollowOrganizationEvent event, Emitter<QRCodeScannerState> emit) async {
    try {
      emit(QRCodeScannerLoading());
      final result = await _followOrganizationDetailUsecase(
        FollowOrganizationDetailParams(
          orgId: event.orgId,
          follow: event.follow ? "true" : "false",
        ),
      );
      result.fold(
            (failure) => emit(QRCodeScannerFailure(failure)),
            (response) => emit(FollowOrganizationSuccess(response)),
      );
    } catch (e) {
      emit(QRCodeScannerFailure(
          ExceptionFailure("Something went wrong. Please try again.")));
    }
  }

  void onAddToSavePhoto(
      AddToSavePhoto event, Emitter<QRCodeScannerState> emit) async {
    try {
      emit(QRCodeScannerLoading());
      final result = await _addToSavePhotoUsecase(event.photoId);
      result.fold(
            (failure) => emit(QRCodeScannerFailure(failure)),
            (user) => emit(RemoveFromFavouriteApiSuccess(user)),
      );
    } catch (e) {
      emit(QRCodeScannerFailure(
          ExceptionFailure("Something went wrong. Please try again.")));
    }
  }
  void onAddVisitedSite(
      AddSiteVisitEvent event, Emitter<QRCodeScannerState> emit) async {
    try {
      //   emit(SitePreviewLoading());
      final result = await _addToVisitedSiteUsecase(event.siteId);
      // result.fold(
      //       (failure) => emit(SitePreviewFail(failure)),
      //       (user) => emit(AddSiteVisitApiSuccess(user)),
      // );
    } catch (e) {
      // emit(SitePreviewFail(ExceptionFailure("Something went wrong. Please try again.")));
    }
  }
}
