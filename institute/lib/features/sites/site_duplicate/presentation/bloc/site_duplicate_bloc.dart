import 'package:bloc/bloc.dart';
import 'package:tmo_institution/core/error/failures.dart';
import 'package:tmo_institution/core/usecases/usecase.dart';
import 'package:tmo_institution/features/sites/site_duplicate/domain/usecases/get_site_create_detail_usecases.dart';
import 'package:tmo_institution/features/sites/site_duplicate/domain/usecases/update_usecases.dart';
import 'package:tmo_institution/features/sites/site_duplicate/domain/usecases/usecases.dart';
import 'package:tmo_institution/features/sites/site_duplicate/presentation/bloc/site_duplicate_event.dart';
import 'package:tmo_institution/features/sites/site_duplicate/presentation/bloc/site_duplicate_state.dart';
import '../../data/models/language/language_data_items.dart';

class SiteDuplicateBloc extends Bloc<SiteDuplicateEvent, SiteDuplicateState> {
  final SiteDuplicateUsecase siteDuplicateUseCase;
  final UpdateSiteDuplicateUsecase updateSiteDuplicateUsecase;
  final GetSiteDuplicateLanguagesDetailUsecases getSiteDuplicateLanguagesDetailUsecases;

  List<Map<String, String>> otherData = [];
  String siteName = "Site Name";
  String? selectedItem;

  SiteDuplicateBloc(
      {required this.siteDuplicateUseCase,
      required this.updateSiteDuplicateUsecase,
      required this.getSiteDuplicateLanguagesDetailUsecases})
      : super(SiteDuplicatePopupInitial()) {
    on<CreateSiteEvent>(onSubmit);
    on<UpdateSiteDuplicateEvent>(onUpdateSiteData);
    on<GetSiteDuplicateLanguagesDetailEvent>(onGetSiteLanguagesDetail);
  }

  void onGetSiteLanguagesDetail(GetSiteDuplicateLanguagesDetailEvent event,
      Emitter<SiteDuplicateState> emit) async {
    try {
      emit(SiteDuplicatePopupLoading());
      final result = await getSiteDuplicateLanguagesDetailUsecases(NoParams());
      result.fold(
        (failure) => emit(SiteDuplicatePopupFailure(
          failure,
        )),
        (user) {
          emit(GetSiteCreateLanguagesDetailDataSuccess(user.data?.items??[]));
        },
      );
    } catch (e) {
      print("error  ${e.toString()}");
      emit(SiteDuplicatePopupFailure(
          ExceptionFailure("Something went wrong. Please try again.")));
    }
  }

  void onSubmit(CreateSiteEvent event, Emitter<SiteDuplicateState> emit) async {
    try {
      emit(SiteDuplicatePopupLoading());
      final result = await siteDuplicateUseCase(event.param);
      result.fold(
        (failure) => emit(SiteDuplicatePopupFailure(
          failure,
        )),
        (user) => emit(CreatedSiteDataSuccess(user)),
      );
    } catch (e) {
      print("error  ${e.toString()}");
      emit(SiteDuplicatePopupFailure(
          ExceptionFailure("Something went wrong. Please try again.")));
    }
  }

  onUpdateSiteData(
      UpdateSiteDuplicateEvent event, Emitter<SiteDuplicateState> emit) async {
    try {
      emit(SiteDuplicatePopupLoading());
      final result = await updateSiteDuplicateUsecase(event.param);
      result.fold(
        (failure) => emit(SiteDuplicatePopupFailure(
          failure,
        )),
        (user) => emit(SiteDuplicateUpdateDataSuccess(user)),
      );
    } catch (e) {
      print("error  ${e.toString()}");
      emit(SiteDuplicatePopupFailure(
          ExceptionFailure("Something went wrong. Please try again.")));
    }
  }
}
