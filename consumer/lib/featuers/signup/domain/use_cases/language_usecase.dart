import 'package:dartz/dartz.dart';
import 'package:tmo/core/usecases/usecase.dart';
import 'package:tmo/featuers/signin/domain/repositories/signin_repository.dart';
import '../../../../core/error/failures.dart';
import '../../data/models/Language/lang_model.dart';
import '../repositories/signup_repository.dart';

class GetLanguages implements UseCase<List<LanguageDataItems>, NoParams> {
  final SignupRepository repository;

  GetLanguages(this.repository);

  @override
  Future<Either<Failure, List<LanguageDataItems>>> call(NoParams params) async {
    return await repository.getLanguages();
  }
}