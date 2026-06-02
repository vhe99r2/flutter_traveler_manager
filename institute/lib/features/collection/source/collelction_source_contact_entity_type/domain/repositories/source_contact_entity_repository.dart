import 'package:dartz/dartz.dart';
import 'package:tmo_institution/features/collection/source/collelction_source_contact_entity_type/data/models/Source_contact_entity_list_response.dart';
import 'package:tmo_institution/features/collection/source/collelction_source_contact_entity_type/data/models/createContactEntity/Create_source_contact_entity_response.dart';
import 'package:tmo_institution/features/collection/source/collelction_source_contact_entity_type/data/models/createContactEntity/update_source_contact_entity_respose.dart';
import 'package:tmo_institution/features/collection/source/collelction_source_contact_entity_type/domain/use_cases/create_source_contact_entity_usecase.dart';
import 'package:tmo_institution/features/collection/source/collelction_source_contact_entity_type/domain/use_cases/delete_source_contact_entity_usecase.dart';
import 'package:tmo_institution/features/collection/source/collelction_source_contact_entity_type/domain/use_cases/get_source_contact_entity_list_usecase.dart';
import '../../../../../../core/error/failures.dart';

abstract class SourceContactEntityRepository {
  Future<Either<Failure, SourceContactEntityListResponse>>
      getSourceContactEntityList(SourceContactEntityListParams params);
  Future<Either<Failure, CreateSourceContactEntityResponse>>
      createSourceContactEntity(CreateSourceContactEntityParams params);
  Future<Either<Failure, UpdateSourceContactEntityResponse>>
      updateSourceContactEntity(
          CreateSourceContactEntityParams params, int updateId);
  Future<Either<Failure, CreateSourceContactEntityResponse>>
      deleteSourceContactEntity(DeleteSourceContactEntityParams params);
}
