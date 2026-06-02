import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:tmo_institution/features/collection/source/collelction_source_contact_entity_type/data/models/Source_contact_entity_list_response.dart';
import 'package:tmo_institution/features/collection/source/collelction_source_contact_entity_type/domain/repositories/source_contact_entity_repository.dart';
import '../../../../../../core/error/failures.dart';
import '../../../../../../core/usecases/usecase.dart';

class GetSourceContactEntityListUsecase
    implements
        UseCase<SourceContactEntityListResponse,
            SourceContactEntityListParams> {
  final SourceContactEntityRepository repository;
  GetSourceContactEntityListUsecase(this.repository);

  @override
  Future<Either<Failure, SourceContactEntityListResponse>> call(
      SourceContactEntityListParams params) async {
    return await repository.getSourceContactEntityList(params);
  }
}

class SourceContactEntityListParams extends Equatable {
  final int page;
  final int pageSize;
  final String search;
  final bool isContact;
  const SourceContactEntityListParams(
      {required this.page,
      required this.pageSize,
      required this.search,
      required this.isContact});

  Map<String, dynamic> toJson() => {
        "page": page,
        "pageSize": pageSize,
        "search": search,
      };

  @override
  List<Object?> get props => [page, pageSize, search];
}
