import 'package:dartz/dartz.dart';
import 'package:tmo_institution/features/collection/collection_owner/data/models/CollectionOwnerResponse.dart';
import 'package:tmo_institution/features/collection/collection_owner/data/models/create_owner/Create_owner_response.dart';
import 'package:tmo_institution/features/collection/collection_owner/domain/use_cases/create_collection_owner_usecase.dart';
import 'package:tmo_institution/features/collection/collection_owner/domain/use_cases/get_collection_owner_usecase.dart';
import '../../../../../core/error/failures.dart';

abstract class CollectionOwnerRepository {
  Future<Either<Failure, CollectionOwnerResponse>> getCollectionOwner(
      CollectionCommonListParams params);
  Future<Either<Failure, CreateCollectionOwnerResponse>> createCollectionOwner(
      CreateCollectionOwnerParams params);
  Future<Either<Failure, CreateCollectionOwnerResponse>> updateOwner(
      CreateCollectionOwnerParams params, int updateId);
  Future<Either<Failure, CreateCollectionOwnerResponse>> deleteOwner(
      int updateId);
}
