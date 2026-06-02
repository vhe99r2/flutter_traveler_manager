import 'package:dartz/dartz.dart';
import 'package:tmo_institution/core/error/failures.dart';
import 'package:tmo_institution/features/sites/site_duplicate/data/models/CreateSiteParams.dart';
import '../../data/models/create_duplicate_tmo_site_response.dart';
import '../../data/models/language/language_response.dart';


abstract class SiteDuplicateRepository {
  Future<Either<Failure, CreateDuplicateTmoSiteResponse>> onSubmit(
      CreateDuplicateSiteParams params);
  Future<Either<Failure, LanguageResponse>> onGetLanguagesDetail();
  // Future<Either<Failure, CreateTmoSiteDuplicateResponse>> onUpdate(
  //     CreateDuplicateSiteParams params);
}
