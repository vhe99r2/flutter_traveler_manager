import 'package:bloc/bloc.dart';
import 'package:tmo_institution/core/error/failures.dart';
import 'package:tmo_institution/features/sites/site_create/data/models/CreateSiteParams.dart';
import 'package:tmo_institution/features/sites/site_select_audio/domain/usecases/get_voice_site_usecases.dart';
import 'package:tmo_institution/features/sites/site_select_audio/domain/usecases/generate_text_to_speech_usecases.dart';
import 'package:tmo_institution/features/sites/site_select_audio/domain/usecases/usecases.dart';
import 'package:tmo_institution/features/sites/site_select_audio/presentation/bloc/site_select_audio_event.dart';
import 'package:tmo_institution/features/sites/site_select_audio/presentation/bloc/site_select_audio_state.dart';

import '../../domain/usecases/delete_audio_usecase.dart';
import '../../domain/usecases/fetch_org_audio_usecase.dart';
import '../../domain/usecases/update_audio_name_param_usecase.dart';

class SiteSelectAudioBloc
    extends Bloc<SiteSelectAudioEvent, SiteSelectAudioState> {
  final UploadSelectAudioUsecase uploadSelectAudioUseCase;
  final GenerateTextToSpeechSiteSelectAudioUsecase
      generateTextToSpeechSiteSelectAudioUsecase;
  final GetVoiceTmoSiteUsecases getVoiceTmoSiteUsecases;
  final FetchOrgAudioUsecase fetchOrgAudioUsecase;
  final UpdateAudioNameUsecase updateAudioNameUsecase;
  final DeleteAudioUsecase deleteAudioUsecase;
  CreateSiteParams? paramsObj;
  int editImageIndex = 0;
  String siteName = "Site Name";

  SiteSelectAudioBloc(
      {required this.uploadSelectAudioUseCase,
      required this.generateTextToSpeechSiteSelectAudioUsecase,
      required this.getVoiceTmoSiteUsecases,
        required this.fetchOrgAudioUsecase,
        required this.updateAudioNameUsecase,
        required this.deleteAudioUsecase
      })
      : super(SiteSelectAudioPopupInitial()) {
    on<UploadSiteSelectAudioEvent>(onSubmit);
    on<FetchOrgAudioEvent>(onFetchOrgAudio);
    on<UpdateAudioNameEvent>(_onUpdateAudioNameEvent);
    on<DeleteAudioEvent>(_onDeleteAudioEvent);
    on<GetVoiceEvent>(onGetVoice);
    on<GenerateTextToSpeechSiteSelectAudioEvent>(
        ongenerateTextToSpeechSiteSelectAudioData);
  }


  void onGetVoice(
      GetVoiceEvent event, Emitter<SiteSelectAudioState> emit) async {
    try {
      emit(SiteSelectAudioPopupLoading());
      final result = await getVoiceTmoSiteUsecases(event.params);
      result.fold(
        (failure) => emit(SiteSelectAudioPopupFailure(
          failure,
        )),
        (user) {
          emit(GetVoiceSiteDataSuccess(user.data!));
        },
      );
    } catch (e) {
      print("error  ${e.toString()}");
      emit(SiteSelectAudioPopupFailure(
          ExceptionFailure("Something went wrong. Please try again.")));
    }
  }

  void onSubmit(UploadSiteSelectAudioEvent event,
      Emitter<SiteSelectAudioState> emit) async {
    try {
      emit(SiteSelectAudioPopupLoading());
      final result = await uploadSelectAudioUseCase(event.param);
      result.fold(
        (failure) => emit(SiteSelectAudioPopupFailure(
          failure,
        )),
        (user) => emit(UploadSelectAudioPopupSuccess(user.data)),
      );
    } catch (e) {
      print("error  ${e.toString()}");
      emit(SiteSelectAudioPopupFailure(
          ExceptionFailure("Something went wrong. Please try again.")));
    }
  }

  ongenerateTextToSpeechSiteSelectAudioData(
      GenerateTextToSpeechSiteSelectAudioEvent event,
      Emitter<SiteSelectAudioState> emit) async {
    try {
      emit(SiteSelectAudioPopupLoading());
      final result =
          await generateTextToSpeechSiteSelectAudioUsecase(event.params);
      result.fold(
        (failure) => emit(SiteSelectAudioPopupFailure(
          failure,
        )),
        (user) => emit(
            GenerateTextToSpeechSiteSelectAudioUpdateDataSuccess(user.data)),
      );
    } catch (e) {
      print("error  ${e.toString()}");
      emit(SiteSelectAudioPopupFailure(
          ExceptionFailure("Something went wrong. Please try again.")));
    }
  }
  void onFetchOrgAudio(
      FetchOrgAudioEvent event, Emitter<SiteSelectAudioState> emit) async {
    try {
      emit(SiteSelectAudioPopupLoading());
      final result = await fetchOrgAudioUsecase(event.params);
      result.fold(
            (failure) => emit(SiteSelectAudioPopupFailure(
          failure,
        )),
            (response) {
          emit(FetchOrgAudioSuccess(response.data ?? []));
        },
      );
    } catch (e) {
      print("error  ${e.toString()}");
      emit(SiteSelectAudioPopupFailure(
          ExceptionFailure("Something went wrong. Please try again.")));
    }
  }
  Future<void> _onUpdateAudioNameEvent(
      UpdateAudioNameEvent event,
      Emitter<SiteSelectAudioState> emit,
      ) async {
    emit(SiteSelectAudioPopupLoading());
    final result = await updateAudioNameUsecase(event.params);
    result.fold(
          (failure) => emit(SiteSelectAudioPopupFailure(failure)),
          (data) => emit(UpdateAudioNameSuccess(data, event.params.audioId, event.params.audioFileName)),
    );
  }
  Future<void> _onDeleteAudioEvent(
      DeleteAudioEvent event,
      Emitter<SiteSelectAudioState> emit,
      ) async {
    emit(SiteSelectAudioPopupLoading());
    final result = await deleteAudioUsecase(event.params);
    result.fold(
          (failure) => emit(SiteSelectAudioPopupFailure(failure)),
          (data) => emit(DeleteAudioSuccess(data.message ?? 'Deleted successfully', event.params.audioId)),
    );
  }
}
