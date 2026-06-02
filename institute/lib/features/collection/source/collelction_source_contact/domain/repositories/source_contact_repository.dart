import 'package:dartz/dartz.dart';
import 'package:tmo_institution/features/collection/source/collelction_source_contact/data/models/Source_contact_list_response.dart';
import 'package:tmo_institution/features/collection/source/collelction_source_contact/data/models/createContactEntity/Create_source_contact_response.dart';
import 'package:tmo_institution/features/collection/source/collelction_source_contact/data/models/createContactEntity/update_source_contact_respose.dart';
import 'package:tmo_institution/features/collection/source/collelction_source_contact/domain/use_cases/create_source_contact_usecase.dart';
import 'package:tmo_institution/features/collection/source/collelction_source_contact/domain/use_cases/get_source_contact_list_usecase.dart';
import '../../../../../../core/error/failures.dart';

abstract class SourceContactRepository {
  Future<Either<Failure, SourceContactListResponse>> getSourceContactList(
      SourceContactListParams params);
  Future<Either<Failure, CreateSourceContactResponse>> createSourceContact(
      CreateSourceContactParams params);
  Future<Either<Failure, UpdateSourceContactResponse>> updateSourceContact(
      CreateSourceContactParams params, int updateId);
  Future<Either<Failure, CreateSourceContactResponse>> deleteSourceContact(
      int updateId);
}
