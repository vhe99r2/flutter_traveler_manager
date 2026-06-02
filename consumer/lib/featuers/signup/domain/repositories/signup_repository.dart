import 'package:dartz/dartz.dart';
import 'package:tmo/featuers/signup/data/models/sitePreference/SitePreferenceResponse.dart';
import 'package:tmo/featuers/signup/data/models/user/signup_response.dart';
import 'package:tmo/featuers/signup/domain/entities/user/user.dart';
import 'package:tmo/featuers/signup/domain/use_cases/consumer_sign_up_usecase.dart';
import '../../../../core/error/failures.dart';
import '../../data/models/Language/lang_model.dart';


abstract class SignupRepository {
  Future<Either<Failure, SignupResponse>> signup(SignUpParams params);
  Future<Either<Failure, User>> getCachedUser();
  Future<Either<Failure,SitePreferenceResponse>> getSitePreference();
  Future<Either<Failure, List<LanguageDataItems>>> getLanguages();
}
