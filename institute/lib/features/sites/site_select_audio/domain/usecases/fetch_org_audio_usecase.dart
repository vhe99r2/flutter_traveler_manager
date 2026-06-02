import 'package:dartz/dartz.dart';
import 'package:tmo_institution/core/error/failures.dart';
import 'package:tmo_institution/core/usecases/usecase.dart';
import 'package:tmo_institution/features/sites/site_select_audio/data/models/fetch_org_audio_response.dart';
import 'package:tmo_institution/features/sites/site_select_audio/domain/repositories/repositories.dart';

class FetchOrgAudioUsecase implements UseCase<FetchOrgAudioResponse, NoParams> {
  final SiteSelectAudioRepository repository;

  FetchOrgAudioUsecase(this.repository);

  @override
  Future<Either<Failure, FetchOrgAudioResponse>> call(NoParams params) async {
    return await repository.fetchOrgAudio();
  }
}