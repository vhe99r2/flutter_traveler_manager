import 'package:dartz/dartz.dart';

import '../../../../../core/error/failures.dart';
import '../../../../../core/usecases/usecase.dart';
import '../../data/models/site_select_audio/delete_audio.dart';
import '../repositories/repositories.dart';

class DeleteAudioUsecase implements UseCase<DeleteAudioResponse, DeleteAudioParams> {
  final SiteSelectAudioRepository repository;

  DeleteAudioUsecase(this.repository);

  @override
  Future<Either<Failure, DeleteAudioResponse>> call(DeleteAudioParams params) async {
    return await repository.deleteAudio(params);
  }
}