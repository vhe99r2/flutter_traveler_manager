import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:tmo_institution/core/error/failures.dart';
import 'package:tmo_institution/core/usecases/usecase.dart';
import 'package:tmo_institution/features/sites/site_select_audio/data/models/Site_get_voice_response.dart';
import 'package:tmo_institution/features/sites/site_select_audio/domain/repositories/repositories.dart';

class GetVoiceTmoSiteUsecases
    implements UseCase<SiteGetVoiceResponse, GetVoiceNoParams> {
  final SiteSelectAudioRepository repository;
  GetVoiceTmoSiteUsecases(this.repository);

  @override
  Future<Either<Failure, SiteGetVoiceResponse>> call(GetVoiceNoParams params) {
    return repository.onGetVoiceTmoSite();
  }
}

class GetVoiceNoParams extends Equatable {
  @override
  List<Object> get props => [];
}
