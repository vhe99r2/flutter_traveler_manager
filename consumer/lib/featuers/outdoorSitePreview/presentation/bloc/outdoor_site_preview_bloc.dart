import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:tmo/featuers/sitePreview/data/models/FollowOrganisation.dart';
import 'package:tmo/featuers/sitePreview/domain/use_cases/submit_report_content_usecase.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../../../organizationView/organization_detail/domain/usecases/follow_organization_detail_usercases.dart';
import '../../../signup/data/models/user/signup_response.dart';
import '../../../sitePreview/data/models/OrganizationTmoSitePhoto.dart';
import '../../../sitePreview/data/models/RatingResponse.dart';
import '../../../sitePreview/data/models/ReportContentResponse.dart';
import '../../../sitePreview/data/models/SiteDetailData.dart';
import '../../../sitePreview/data/models/addFavourite/AddFavouriteResponse.dart';
import '../../../sitePreview/domain/use_cases/add_to_favourite_usecase.dart';
import '../../../sitePreview/domain/use_cases/add_to_save_photo_usecase.dart';
import '../../../sitePreview/domain/use_cases/add_to_visited_site_usecase.dart';
import '../../../sitePreview/domain/use_cases/get_cached_user_usecase.dart';
import '../../../sitePreview/domain/use_cases/remove_from_favourite_usecase.dart';
import '../../../sitePreview/domain/use_cases/site_preview_usecase.dart';
import '../../../sitePreview/domain/use_cases/submit_rating_usecase.dart';

part 'outdoor_site_preview_event.dart';
part 'outdoor_site_preview_state.dart';

class OutdoorSitePreviewBloc
    extends Bloc<OutdoorSitePreviewEvent, OutdoorSitePreviewState> {
  final SitePreviewUseCase _sitePreviewUseCase;
  final AddToFavouriteUseCase _addToFavouriteUseCase;
  final AddToSavePhotoUsecase _addToSavePhotoUsecase;
  final AddToVisitedSiteUsecase _addToVisitedSiteUsecase;
  final RemoveFromFavouriteUsecase _removeFromFavouriteUsecase;
  final LocalDataUserUseCase _previewUseCase;
  final FollowOrganizationDetailUsecase _followOrganizationDetailUsecase;
  final SubmitRatingUseCase _submitRatingUseCase;
  final SubmitReportContentUsecase _submitReportContentUsecase;
  SiteDetailData? selectedItem;
  OutdoorSitePreviewBloc(
      this._sitePreviewUseCase,
      this._addToFavouriteUseCase,
      this._addToVisitedSiteUsecase,
      this._addToSavePhotoUsecase,
      this._removeFromFavouriteUsecase,
      this._previewUseCase,
      this._followOrganizationDetailUsecase,
      this._submitRatingUseCase,
      this._submitReportContentUsecase)
      : super(OutdoorSitePreviewInitial()) {
    on<OutdoorSitePreviewEvent>((event, emit) {});
    on<AddFavouriteEvent>(onAddToFavourite);
    on<AddSiteVisitEvent>(onAddVisitedSite);
    on<AddToSavePhoto>(onAddToSavePhoto);
    on<RemoveFromFavouriteEvent>(onRemoveFromFavourite);
    on<FollowOrganizationEvent>(onFollowOrganization);
    on<SubmitRatingEvent>(_onSubmitRating);
    on<SubmitReportContentEvent>(_onSubmitReportContent);
    on<SitePreviewGetDataEvent>((event, emit) async {
      try {
        // emit(SitePreviewLoading());
        final result = await _sitePreviewUseCase(SitePreviewParams(siteId: event.id, ticketId: 0));
        result.fold(
          (failure) => emit(SitePreviewFail(failure)),
          (user) => emit(SitePreviewApiSuccess(user)),
        );
      } catch (e) {
        emit(SitePreviewFail(
            ExceptionFailure("Something went wrong. Please try again.")));
      }
    });

    on<SelectedPhotoEvent>((event, emit) {
      emit(SelectedPhotoIndex(event.selectedData));
    });

    on<PreviewCheckUserLoginEvent>((event, emit) async {
      try {
        final result = await _previewUseCase(NoParams());
        result.fold(
          (failure) => emit(SitePreviewFail(failure)),
          (user) => emit(UserTokenSuccessState(user)),
        );
      } catch (e) {
        emit(SitePreviewFail(CacheFailure()));
      }
    });
  }
  void onAddToSavePhoto(
      AddToSavePhoto event, Emitter<OutdoorSitePreviewState> emit) async {
    try {
      emit(SitePreviewLoading());
      final result = await _addToSavePhotoUsecase(event.photoId);
      result.fold(
            (failure) => emit(SitePreviewFail(failure)),
            (user) => emit(RemoveFromFavouriteApiSuccess(user)),
      );
    } catch (e) {
      emit(SitePreviewFail(
          ExceptionFailure("Something went wrong. Please try again.")));
    }
  }

  Future<void> _onSubmitReportContent(
      SubmitReportContentEvent event,
      Emitter<OutdoorSitePreviewState> emit,
      ) async {
    try {
      emit(SitePreviewLoading());
      final result = await _submitReportContentUsecase(event.params!);
      result.fold(
            (failure) => emit(SitePreviewFail(failure)),
            (response) => emit(ReportContentSubmittingSuccessState(response)),
      );
    } catch (e) {
      emit(SitePreviewFail(ExceptionFailure("Failed to submit rating")));
    }
  }
  void onAddToFavourite(
      AddFavouriteEvent event, Emitter<OutdoorSitePreviewState> emit) async {
    try {
      emit(SitePreviewLoading());
      final result = await _addToFavouriteUseCase(event.id);
      result.fold(
        (failure) => emit(SitePreviewFail(failure)),
        (user) => emit(AddToFavouriteApiSuccess(user)),
      );
    } catch (e) {
      emit(SitePreviewFail(
          ExceptionFailure("Something went wrong. Please try again.")));
    }
  }

  void onAddVisitedSite(
      AddSiteVisitEvent event, Emitter<OutdoorSitePreviewState> emit) async {
    try {
      //   emit(SitePreviewLoading());
      final result = await _addToVisitedSiteUsecase(event.id);
      // result.fold(
      //       (failure) => emit(SitePreviewFail(failure)),
      //       (user) => emit(AddSiteVisitApiSuccess(user)),
      // );
    } catch (e) {
      // emit(SitePreviewFail(ExceptionFailure("Something went wrong. Please try again.")));
    }
  }

  void onRemoveFromFavourite(RemoveFromFavouriteEvent event,
      Emitter<OutdoorSitePreviewState> emit) async {
    try {
      emit(SitePreviewLoading());
      final result = await _removeFromFavouriteUsecase(event.id);
      result.fold(
        (failure) => emit(SitePreviewFail(failure)),
        (user) => emit(RemoveFromFavouriteApiSuccess(user)),
      );
    } catch (e) {
      emit(SitePreviewFail(
          ExceptionFailure("Something went wrong. Please try again.")));
    }
  }
  void onFollowOrganization(
      FollowOrganizationEvent event, Emitter<OutdoorSitePreviewState> emit) async {
    try {
      emit(SitePreviewLoading());
      final result = await _followOrganizationDetailUsecase(
        FollowOrganizationDetailParams(
          orgId: event.orgId,
          follow: event.follow ? "true" : "false",
        ),
      );
      result.fold(
            (failure) => emit(SitePreviewFail(failure)),
            (response) => emit(FollowOrganizationSuccess(response)),
      );
    } catch (e) {
      emit(SitePreviewFail(
          ExceptionFailure("Something went wrong. Please try again.")));
    }
  }

  Future<void> _onSubmitRating(
      SubmitRatingEvent event,
      Emitter<OutdoorSitePreviewState> emit,
      ) async {
    try {
      emit(SitePreviewLoading());
      final result = await _submitRatingUseCase(
        SubmitRatingParams(
          siteId: event.siteId,
          rating: event.rating,
          comments: event.comments,
        ),
      );
      result.fold(
            (failure) => emit(SitePreviewFail(failure)),
            (response) => emit(RatingSubmittedSuccess(response)),
      );
    } catch (e) {
      emit(SitePreviewFail(ExceptionFailure("Failed to submit rating")));
    }
  }
}
