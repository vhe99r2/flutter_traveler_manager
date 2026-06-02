import 'package:dartz/dartz.dart';
import 'package:tmo_institution/features/collection/collection_owner/domain/use_cases/get_collection_owner_usecase.dart';
import 'package:tmo_institution/features/collection/collection_sub_collection/data/models/SubCollectionListResponse.dart';
import 'package:tmo_institution/features/collection/collection_sub_collection/data/models/createSubcollection/Create_subcollection_response.dart';
import 'package:tmo_institution/features/collection/collection_sub_collection/domain/use_cases/create_subcollection_usecase.dart';
import 'package:tmo_institution/features/collection/collection_sub_collection/domain/use_cases/update_subcollection_usecase.dart';
import '../../../../../core/error/failures.dart';

abstract class SubCollectionListRepository {
  Future<Either<Failure, SubCollectionListResponse>> getSubCollection(
      CollectionCommonListParams params);
  Future<Either<Failure, CreateSubcollectionResponse>> createSubCollection(
      CreateSubCollectionParams params);
  Future<Either<Failure, CreateSubcollectionResponse>> updateSubCollection(
      UpdateSubCollectionParams params, int updateId);
  Future<Either<Failure, CreateSubcollectionResponse>> deleteSubCollection(
      int deleteId);
}
