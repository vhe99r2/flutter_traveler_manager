import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:tmo/featuers/direction/presentation/bloc/direction_screen_bloc.dart';
import 'package:tmo/featuers/saved_item/data/models/SavePhotoItems.dart';
import 'package:tmo/featuers/saved_item/domain/use_cases/get_save_photo_usecase.dart';
part 'save_photo_event.dart';
part 'save_photo_state.dart';

class SavePhotoBloc extends Bloc<SavePhotoEvent, SavePhotoState> {
  final GetSavePhotoUsecase getSavePhotoUsecase;
  int pageSize = 50;
  String search = "";
  int totalItem = 0;
  int totalPage = 1;
  int currentPage = 1;

  SavePhotoBloc(this.getSavePhotoUsecase) : super(SavePhotoInitial()) {
    on<LoadSavePhotoEvent>(onGetSavePhoto);
  }

  void onGetSavePhoto(
      LoadSavePhotoEvent event, Emitter<SavePhotoState> emit) async {
    try {
      emit(SavePhotoLoading());
      final result = await getSavePhotoUsecase(GetSavePhotoParams(
          page: currentPage.toString(),
          limit: pageSize.toString(),
          search: search));
      result.fold(
        (failure) => emit(SavePhotoError(failure.toString())),
        (user) {
          totalItem = user.data!.meta?.totalItems?.toInt() ?? 0;
          totalPage = user.data!.meta?.totalPages?.toInt() ?? 0;
          currentPage = user.data!.meta?.currentPage?.toInt() ?? 0;
          emit(SavePhotoLoaded(user.data!.items ?? []));
        },
      );
    } catch (e) {
      emit(SavePhotoError(e.toString()));
    }
  }
}
