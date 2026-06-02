import 'package:equatable/equatable.dart';
import 'package:tmo_institution/core/error/failures.dart';
import 'package:tmo_institution/features/sites/site_select_audio/data/models/Site_get_voice_response.dart';

import '../../data/models/fetch_org_audio_response.dart';
import '../../domain/usecases/update_audio_name_param_usecase.dart';

abstract class SiteSelectAudioState extends Equatable {
  @override
  List<Object?> get props => [];
}

class SiteSelectAudioPopupInitial extends SiteSelectAudioState {}

class SiteSelectAudioPopupLoading extends SiteSelectAudioState {}

class SiteSelectAudioPopupSuccess extends SiteSelectAudioState {}

class UploadSelectAudioPopupSuccess extends SiteSelectAudioState {
  final String? data;

  UploadSelectAudioPopupSuccess(this.data);

  @override
  List<Object?> get props => [data];
}

class SiteSelectAudioPopupFailure extends SiteSelectAudioState {
  final Failure failure;

  SiteSelectAudioPopupFailure(this.failure);

  @override
  List<Object?> get props => [failure];
}

class SiteSelectAudioUpdateDataSuccess extends SiteSelectAudioState {}

class GenerateTextToSpeechSiteSelectAudioUpdateDataSuccess extends SiteSelectAudioState {
  final String? data;
  GenerateTextToSpeechSiteSelectAudioUpdateDataSuccess(this.data);
  @override
  List<Object?> get props => [data];
}
class SiteSelectAudioDeletePhotoDataSuccess extends SiteSelectAudioState {}

class GetVoiceSiteDataSuccess extends SiteSelectAudioState {
  final SiteGetVoiceData siteGetVoiceDataItems;
  GetVoiceSiteDataSuccess(this.siteGetVoiceDataItems);
  @override
  List<Object?> get props => [siteGetVoiceDataItems];
}
class FetchOrgAudioSuccess extends SiteSelectAudioState {
  final List<OrgAudioData> audioFiles;
   FetchOrgAudioSuccess(this.audioFiles);

  @override
  List<Object> get props => [audioFiles];
}
class UpdateAudioNameSuccess extends SiteSelectAudioState {
  final UpdateAudioNameResponse response;
  final int audioId;
  final String updatedName;

   UpdateAudioNameSuccess(this.response, this.audioId, this.updatedName);

  @override
  List<Object> get props => [response, audioId, updatedName];
}
class DeleteAudioSuccess extends SiteSelectAudioState {
  final String message;
  final int deletedAudioId;

  DeleteAudioSuccess(this.message, this.deletedAudioId);
}
