import 'package:dartz/dartz.dart';
import 'package:tmo_institution/features/collection/source/collelction_source_entity/data/models/Source_entity_list_response.dart';
import 'package:tmo_institution/features/collection/source/collelction_source_entity/data/models/createSourceEntity/Create_source_entity_response.dart';
import 'package:tmo_institution/features/collection/source/collelction_source_entity/data/models/createSourceEntity/update_source_entity_respose.dart';
import 'package:tmo_institution/features/collection/source/collelction_source_entity/domain/use_cases/create_source_entity_usecase.dart';
import 'package:tmo_institution/features/collection/source/collelction_source_entity/domain/use_cases/get_source_entity_list_usecase.dart';
import '../../../../../../core/error/failures.dart';

abstract class SourceEntityRepository {
  Future<Either<Failure, SourceEntityListResponse>> getSourceEntityList(
      SourceEntityListParams params);
  Future<Either<Failure, CreateSourceEntityResponse>> createSourceEntity(
      CreateSourceEntityParams params);
  Future<Either<Failure, UpdateSourceEntityResponse>> updateSourceEntity(
      CreateSourceEntityParams params, int updateId);
  Future<Either<Failure, CreateSourceEntityResponse>> deleteSourceEntity(
      int updateId);
}
