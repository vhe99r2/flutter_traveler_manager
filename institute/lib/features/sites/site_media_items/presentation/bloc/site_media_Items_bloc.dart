import 'package:bloc/bloc.dart';
import 'package:tmo_institution/core/error/failures.dart';
import 'package:tmo_institution/features/sites/site_create/data/models/CreateSiteParams.dart';
import 'package:tmo_institution/features/sites/site_media_items/domain/usecases/delete_tmo_site_photo_usecases.dart';
import 'package:tmo_institution/features/sites/site_media_items/domain/usecases/get_site_media_items_detail_usecases.dart';
import 'package:tmo_institution/features/sites/site_media_items/domain/usecases/update_usecases.dart';
import 'package:tmo_institution/features/sites/site_media_items/domain/usecases/usecases.dart';
import 'package:tmo_institution/features/sites/site_media_items/presentation/bloc/site_mediaI_tems_state.dart';
import 'package:tmo_institution/features/sites/site_media_items/presentation/bloc/site_media_Items_event.dart';

class SiteMediaItemsBloc
    extends Bloc<SiteMediaItemsEvent, SiteMediaItemsState> {
  final SiteMediaItemsUsecase siteMediaItemsUseCase;
  final UpdateSiteMediaItemsUsecase updateSiteMediaItemsUsecase;
  final GetSiteMediaItemsDetailUsecases getSiteMediaItemsDetailUsecases;
  final DeleteTmoSitePhotoUsecases deleteTmoSitePhotoUsecases;
  CreateSiteParams? paramsObj;
  String siteName = "Site Name";
  List<CreateSiteOrganizationCollectionImages> collectionItemList = [];

  SiteMediaItemsBloc(
      {required this.siteMediaItemsUseCase,
      required this.updateSiteMediaItemsUsecase,
      required this.getSiteMediaItemsDetailUsecases,
      required this.deleteTmoSitePhotoUsecases})
      : super(SiteMediaItemsPopupInitial()) {
    on<CreateSiteMediaItemsEvent>(onSubmit);
    on<DeleteTmoSitePhotoByIdEvent>(onDeleteSitePhoto);
    // on<UpdateSiteMediaItemsEvent>(onUpdateSiteMediaItemsData);
    // on<GetSiteMediaItemsDetailEvent>(onGetSiteMediaItemsDetail);
  }

  void onGetSiteMediaItemsDetail(GetSiteMediaItemsDetailEvent event,
      Emitter<SiteMediaItemsState> emit) async {
    try {
      emit(SiteMediaItemsPopupLoading());
      final result = await getSiteMediaItemsDetailUsecases(10);
      result.fold(
        (failure) => emit(SiteMediaItemsPopupFailure(
          failure,
        )),
        (user) {
          emit(GetSiteMediaItemsDataSuccess(user.data!));
        },
      );
    } catch (e) {
      print("error  ${e.toString()}");
      emit(SiteMediaItemsPopupFailure(
          ExceptionFailure("Something went wrong. Please try again.")));
    }
  }

  void onSubmit(CreateSiteMediaItemsEvent event,
      Emitter<SiteMediaItemsState> emit) async {
    try {
      emit(SiteMediaItemsPopupLoading());
      final result = await siteMediaItemsUseCase(event.param);
      result.fold(
        (failure) => emit(SiteMediaItemsPopupFailure(
          failure,
        )),
        (user) => emit(SiteMediaItemsPopupSuccess()),
      );
    } catch (e) {
      print("error  ${e.toString()}");
      emit(SiteMediaItemsPopupFailure(
          ExceptionFailure("Something went wrong. Please try again.")));
    }
  }

  void onDeleteSitePhoto(DeleteTmoSitePhotoByIdEvent event,
      Emitter<SiteMediaItemsState> emit) async {
    try {
      emit(SiteMediaItemsPopupLoading());
      int? photoId = paramsObj!.organizationCollectionImages?[event.selectedIndex].id;
      final result = await deleteTmoSitePhotoUsecases(photoId!);
      result.fold(
            (failure) => emit(SiteMediaItemsPopupFailure(
          failure,
        )),
            (user) => emit(DeleteTmoSitePhotoSuccess(event.selectedIndex)),
      );
    } catch (e) {
      print("error  ${e.toString()}");
      emit(SiteMediaItemsPopupFailure(
          ExceptionFailure("Something went wrong. Please try again.")));
    }
  }

  onUpdateSiteMediaItemsData(UpdateSiteMediaItemsEvent event,
      Emitter<SiteMediaItemsState> emit) async {
    try {
      emit(SiteMediaItemsPopupLoading());
      final result = await updateSiteMediaItemsUsecase(event.params);
      result.fold(
        (failure) => emit(SiteMediaItemsPopupFailure(
          failure,
        )),
        (user) => emit(SiteMediaItemsUpdateDataSuccess()),
      );
    } catch (e) {
      print("error  ${e.toString()}");
      emit(SiteMediaItemsPopupFailure(
          ExceptionFailure("Something went wrong. Please try again.")));
    }
  }
}
