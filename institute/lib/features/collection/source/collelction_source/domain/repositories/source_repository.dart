import 'package:dartz/dartz.dart';
import 'package:tmo_institution/features/collection/source/collelction_source/data/models/createSource/update_source_respose.dart';
import 'package:tmo_institution/features/collection/source/collelction_source/domain/use_cases/create_source_usecase.dart';
import '../../../../../../core/error/failures.dart';
import '../../data/models/Source_list_response.dart';
import '../../data/models/createSource/Create_source_response.dart';
import '../use_cases/get_source_list_usecase.dart';

abstract class SourceRepository {
  Future<Either<Failure, SourceListResponse>> getSourceList(
      SourceListParams params);
  Future<Either<Failure, CreateSourceResponse>> createSource(
      CreateSourceParams params);
  Future<Either<Failure, UpdateSourceResponse>> updateSource(
      CreateSourceParams params, int updateId);
  Future<Either<Failure, CreateSourceResponse>> deleteSource(int updateId);
}
