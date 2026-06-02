import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:tmo_institution/features/collection/source/collelction_source_entity/data/models/Source_entity_list_response.dart';
import 'package:tmo_institution/features/collection/source/collelction_source_entity/domain/repositories/source_entity_repository.dart';
import '../../../../../../core/error/failures.dart';
import '../../../../../../core/usecases/usecase.dart';

class GetSourceEntityListUsecase
    implements UseCase<SourceEntityListResponse, SourceEntityListParams> {
  final SourceEntityRepository repository;
  GetSourceEntityListUsecase(this.repository);

  @override
  Future<Either<Failure, SourceEntityListResponse>> call(
      SourceEntityListParams params) async {
    return await repository.getSourceEntityList(params);
  }
}

class SourceEntityListParams extends Equatable {
  final int page;
  final int pageSize;
  final String search;
  const SourceEntityListParams(
      {required this.page, required this.pageSize, required this.search});

  Map<String, dynamic> toJson() => {
        "page": page,
        "pageSize": pageSize,
        "search": search,
        "source_type": "ENTITY"
      };

  @override
  List<Object?> get props => [page, pageSize, search];
}
