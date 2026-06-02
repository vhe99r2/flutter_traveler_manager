import 'package:dartz/dartz.dart';
import 'package:tmo_institution/core/usecases/usecase.dart';
import 'package:tmo_institution/features/signup/data/models/collectionSize/CollectionSizeData.dart';
import 'package:tmo_institution/features/signup/data/models/companySize/CompanySizeData.dart';
import 'package:tmo_institution/features/signup/data/models/primaryUseOfApp/primary_use_of_app_response.dart';
import 'package:tmo_institution/features/signup/data/models/yourRole/your_role_data.dart';
import 'package:tmo_institution/features/signup/domain/entities/user/user.dart';

import '../../../../core/error/failures.dart';
import '../../data/models/organizationTypes/organization_types_response.dart';
import '../../data/models/user/signup_response.dart';
import '../use_cases/get_organization_types_usecase.dart';
import '../use_cases/institution_sign_up_usecase.dart';

abstract class SignupRepository {
  Future<Either<Failure, SignupResponse>> signup(SignUpParams params);
  Future<Either<Failure, User>> getCachedUser();
  Future<Either<Failure, PrimaryUseOfAppResponse>> getPrimaryUseOfApp();
  Future<Either<Failure, CompanySizeData>> getOrganizationSize();
  Future<Either<Failure, CollectionSizeData>> getOrganizationCollectionSize();
  Future<Either<Failure, YourRoleData>> getYourRoll();
  Future<Either<Failure, OrganizationTypesResponse>> getOrganizationTypes(NoParams params);
}
