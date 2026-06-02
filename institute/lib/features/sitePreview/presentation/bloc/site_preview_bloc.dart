import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:tmo_institution/core/usecases/usecase.dart';
import 'package:tmo_institution/features/sitePreview/data/models/OrganizationTmoSitePhoto.dart';
import 'package:tmo_institution/features/sitePreview/data/models/SiteDetailData.dart';
import 'package:tmo_institution/features/sitePreview/domain/use_cases/site_preview_usecase.dart';
import '../../../../core/error/failures.dart';
import '../../domain/use_cases/get_cached_user_usecase.dart';
import '../../domain/use_cases/get_qrcode_generated_usecase.dart';

part 'site_preview_event.dart';
part 'site_preview_state.dart';

class SitePreviewBloc extends Bloc<SitePreviewEvent, SitePreviewState> {
  final SitePreviewUseCase _sitePreviewUseCase;
  final LocalDataUserUseCase _previewUseCase;
  final GetQrcodeGeneratedUsecase _getQrcodeGeneratedUsecase;
  SitePreviewBloc(this._sitePreviewUseCase, this._previewUseCase,this._getQrcodeGeneratedUsecase)
      : super(SitePreviewInitial()) {
    on<SitePreviewEvent>((event, emit) {});
    on<SitePreviewGetDataEvent>((event, emit) async {
      try {
        // emit(SitePreviewLoading());
        final result = await _sitePreviewUseCase(event.id);
        result.fold((failure) => emit(SitePreviewFail(failure)), (user) {
          emit(SitePreviewApiSuccess(user));
        });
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

    on<SelectedPhotoQRCodeEvent>((event, emit) async{
      try {
        emit(SitePreviewLoading());
        final result = await _getQrcodeGeneratedUsecase(event.params);
        result.fold((failure) => emit(SitePreviewFail(failure)), (user) {
          emit(QRLoaded(user));
        });
      } catch (e) {
        emit(SitePreviewFail(
            ExceptionFailure("Something went wrong. Please try again.")));
      }
    });
  }
}
