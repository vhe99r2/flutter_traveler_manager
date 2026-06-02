import 'package:bloc/bloc.dart';
import 'package:tmo_institution/core/error/failures.dart';
import 'package:tmo_institution/core/usecases/usecase.dart';
import 'package:tmo_institution/features/sites/site_create/data/models/CreateSiteParams.dart';
import 'package:tmo_institution/features/sites/site_media_items/domain/usecases/delete_tmo_site_photo_usecases.dart';
import 'package:tmo_institution/features/sites/site_select_media/domain/usecases/get_images_site_usecases.dart';
import 'package:tmo_institution/features/sites/site_select_media/domain/usecases/get_objects_site_usecases.dart';
import 'package:tmo_institution/features/sites/site_select_media/domain/usecases/get_site_select_media_detail_usecases.dart';
import 'package:tmo_institution/features/sites/site_select_media/domain/usecases/get_generate_image_video_usecases.dart';
import 'package:tmo_institution/features/sites/site_select_media/domain/usecases/usecases.dart';
import 'package:tmo_institution/features/sites/site_select_media/presentation/bloc/site_select_media_event.dart';
import 'package:tmo_institution/features/sites/site_select_media/presentation/bloc/site_select_media_state.dart';

import '../../domain/usecases/get_video_site_usecase.dart';

class SiteSelectMediaBloc
    extends Bloc<SiteSelectMediaEvent, SiteSelectMediaState> {
  final GenerateImageSiteSelectMediaUsecase generateImageSiteSelectMediaUsecase;
  final GenerateImageVideoSelectMediaUsecase
      generateImageVideoSelectMediaUsecase;
  final GetSiteSelectMediaDetailUsecases getSiteSelectMediaDetailUsecases;
  final GetImagesSiteUsecases getImagesSiteUsecases;
  final GetObjectsSiteUsecases getObjectsSiteUsecases;
  final DeleteTmoSitePhotoUsecases deleteTmoSitePhotoUsecases;
  final GetVideosSiteUsecases getVideosSiteUsecases;

  String siteName = "Site Name";
  CreateSiteParams? paramsObj;

  SiteSelectMediaBloc(
      {required this.generateImageSiteSelectMediaUsecase,
      required this.generateImageVideoSelectMediaUsecase,
      required this.getSiteSelectMediaDetailUsecases,
      required this.getImagesSiteUsecases,
      required this.getObjectsSiteUsecases,
      required this.deleteTmoSitePhotoUsecases,
        required this.getVideosSiteUsecases
      })
      : super(SiteSelectMediaPopupInitial()) {
    on<CreateSiteSelectMediaEvent>(onSubmit);
    on<GetImagesSiteEvent>(onGetImagesSite);
    on<GetVideosSiteEvent>(onGetVideosSite);
    on<GetObjectsSiteEvent>(onGetObjectsSite);
    on<GenerateImageVideoMediaEvent>(onGenerateImageVideoSelectMediaData);
    on<DeleteTmoSiteSavedPhotoEvent>(onDeleteSitePhoto);
  }

  void onGetSiteSelectMediaDetail(GetSiteSelectMediaDetailEvent event,
      Emitter<SiteSelectMediaState> emit) async {
    try {
      emit(SiteSelectMediaPopupLoading());
      final result = await getSiteSelectMediaDetailUsecases(10);
      result.fold(
        (failure) => emit(SiteSelectMediaPopupFailure(
          failure,
        )),
        (user) {
          emit(GetSiteSelectMediaDataSuccess(user.data!));
        },
      );
    } catch (e) {
      print("error  ${e.toString()}");
      emit(SiteSelectMediaPopupFailure(
          ExceptionFailure("Something went wrong. Please try again.")));
    }
  }

  void onDeleteSitePhoto(DeleteTmoSiteSavedPhotoEvent event,
      Emitter<SiteSelectMediaState> emit) async {
    try {
      emit(SiteSelectMediaPopupLoading());

      final result = await deleteTmoSitePhotoUsecases(event.photoId);
      result.fold(
            (failure) => emit(SiteSelectMediaPopupFailure(
          failure,
        )),
            (user) => emit(DeleteTmoSiteSavedPhotoSuccessState(event.index)),
      );
    } catch (e) {
      print("error  ${e.toString()}");
      emit(SiteSelectMediaPopupFailure(
          ExceptionFailure("Something went wrong. Please try again.")));
    }
  }

  void onGetImagesSite(
      GetImagesSiteEvent event, Emitter<SiteSelectMediaState> emit) async {
    try {
      emit(SiteSelectMediaPopupLoading());
      final result = await getImagesSiteUsecases(NoParams());
      result.fold(
        (failure) => emit(SiteSelectMediaPopupFailure(
          failure,
        )),
        (user) {
          emit(GetImagesSiteSuccess(user.data!));
        },
      );
    } catch (e) {
      print("error  ${e.toString()}");
      emit(SiteSelectMediaPopupFailure(
          ExceptionFailure("Something went wrong. Please try again.")));
    }
  }
  void onGetVideosSite(
      GetVideosSiteEvent event, Emitter<SiteSelectMediaState> emit) async {
    try {
      emit(SiteSelectMediaPopupLoading());
      final result = await getVideosSiteUsecases(NoParams());
      result.fold(
            (failure) => emit(SiteSelectMediaPopupFailure(failure)),
            (user) {
          emit(GetVideosSiteSuccess(user.data!));
        },
      );
    } catch (e) {
      print("error  ${e.toString()}");
      emit(SiteSelectMediaPopupFailure(
          ExceptionFailure("Something went wrong. Please try again.")));
    }
  }
  void onGetObjectsSite(
      GetObjectsSiteEvent event, Emitter<SiteSelectMediaState> emit) async {
    try {
      emit(SiteSelectMediaPopupLoading());
      final result = await getObjectsSiteUsecases(NoParams());
      result.fold(
        (failure) => emit(SiteSelectMediaPopupFailure(
          failure,
        )),
        (user) {
          emit(GetObjectsSiteSuccess(user.data!));
        },
      );
    } catch (e) {
      print("error  ${e.toString()}");
      emit(SiteSelectMediaPopupFailure(
          ExceptionFailure("Something went wrong. Please try again.")));
    }
  }

  void onSubmit(CreateSiteSelectMediaEvent event,
      Emitter<SiteSelectMediaState> emit) async {
    try {
      emit(SiteSelectMediaPopupLoading());
      final result = await generateImageSiteSelectMediaUsecase(event.param);
      result.fold(
        (failure) => emit(SiteSelectMediaPopupFailure(
          failure,
        )),
        (user) => emit(GenerateImageSiteSelectMediaPopupSuccess(user.data)),
      );
    } catch (e) {
      print("error  ${e.toString()}");
      emit(SiteSelectMediaPopupFailure(
          ExceptionFailure("Something went wrong. Please try again.")));
    }
  }

  onGenerateImageVideoSelectMediaData(GenerateImageVideoMediaEvent event,
      Emitter<SiteSelectMediaState> emit) async {
    try {
      emit(SiteSelectMediaPopupLoading());
      final result = await generateImageVideoSelectMediaUsecase(event.params);
      result.fold(
        (failure) => emit(SiteSelectMediaPopupFailure(
          failure,
        )),
        (user) => emit(SiteSelectMediaUpdateDataSuccess(user.data.videoUrl,user.data.videoId)),
      );
    } catch (e) {
      print("error  ${e.toString()}");
      emit(SiteSelectMediaPopupFailure(
          ExceptionFailure("Something went wrong. Please try again.")));
    }
  }
}
