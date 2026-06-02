import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../../../sitePreview/data/models/OrganizationTmoSitePhoto.dart';
import '../../../sitePreview/data/models/SiteDetailData.dart';
import '../../../sitePreview/domain/use_cases/get_cached_user_usecase.dart';
import '../../../sitePreview/domain/use_cases/site_preview_usecase.dart';

part 'outdoor_site_preview_event.dart';
part 'outdoor_site_preview_state.dart';

class OutdoorSitePreviewBloc extends Bloc<OutdoorSitePreviewEvent, OutdoorSitePreviewState> {
  final SitePreviewUseCase _sitePreviewUseCase;
  final LocalDataUserUseCase _previewUseCase;
  SiteDetailData? selectedItem;
  OutdoorSitePreviewBloc(this._sitePreviewUseCase, this._previewUseCase) : super(OutdoorSitePreviewInitial()) {
    on<OutdoorSitePreviewEvent>((event, emit) {
    });
    on<SitePreviewGetDataEvent>((event, emit) async {
      try {
        emit(SitePreviewLoading());
        final result = await _sitePreviewUseCase(event.id);
        result.fold(
              (failure) => emit(SitePreviewFail(failure)),
              (user) => emit(SitePreviewApiSuccess(user)),
        );
      } catch (e) {
        emit(SitePreviewFail(ExceptionFailure("Something went wrong. Please try again.")));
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
}
