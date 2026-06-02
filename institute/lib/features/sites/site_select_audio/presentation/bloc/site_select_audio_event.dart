import 'package:equatable/equatable.dart';
import 'package:tmo_institution/features/sites/site_select_audio/domain/usecases/get_voice_site_usecases.dart';
import 'package:tmo_institution/features/sites/site_select_audio/domain/usecases/generate_text_to_speech_usecases.dart';
import 'package:tmo_institution/features/sites/site_select_audio/domain/usecases/usecases.dart';

import '../../../../../core/usecases/usecase.dart';
import '../../data/models/site_select_audio/delete_audio.dart';
import '../../domain/usecases/update_audio_name_param_usecase.dart';

abstract class SiteSelectAudioEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

// Add more events as needed
class UploadSiteSelectAudioEvent extends SiteSelectAudioEvent {
  UploadSiteSelectAudioEvent(this.param);

  final UploadAudioParams param;
  @override
  List<Object?> get props => [param];
}

class GenerateTextToSpeechSiteSelectAudioEvent extends SiteSelectAudioEvent {
  GenerateTextToSpeechSiteSelectAudioEvent(this.params);

  final GenerateTextToSpeechSiteSelectAudioParams params;

  @override
  List<Object?> get props => [params];
}

class GetVoiceEvent extends SiteSelectAudioEvent {
  GetVoiceEvent(this.params);
  final GetVoiceNoParams params;
  @override
  List<Object?> get props => [params];
}
class FetchOrgAudioEvent extends SiteSelectAudioEvent {
  final NoParams params;
   FetchOrgAudioEvent(this.params);

  @override
  List<Object> get props => [params];
}
class UpdateAudioNameEvent extends SiteSelectAudioEvent {
  final UpdateAudioNameParams params;

   UpdateAudioNameEvent(this.params);

  @override
  List<Object> get props => [params];
}
class DeleteAudioEvent extends SiteSelectAudioEvent {
  final DeleteAudioParams params;

  DeleteAudioEvent(this.params);
}