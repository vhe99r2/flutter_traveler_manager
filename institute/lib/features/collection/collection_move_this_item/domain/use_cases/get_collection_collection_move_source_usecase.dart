import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:tmo_institution/features/collection/collection_move_this_item/domain/repositories/collection_move_this_item_repository.dart';
import 'package:tmo_institution/features/collection/source/collelction_source_entity/data/models/Source_entity_list_response.dart';
import 'package:tmo_institution/features/collection/source/collelction_source_entity/domain/use_cases/get_source_entity_list_usecase.dart';
import '../../../../../../core/error/failures.dart';
import '../../../../../../core/usecases/usecase.dart';

class GetCollectionMoveThisSourceUsecase
    implements UseCase<SourceEntityListResponse, SourceEntityListParams> {
  final CollectionMoveThisItemRepository repository;
  GetCollectionMoveThisSourceUsecase(this.repository);

  @override
  Future<Either<Failure, SourceEntityListResponse>> call(
      SourceEntityListParams params) async {
    return await repository.getCollectionMoveThisSourceList(params);
  }
}

class CreateCollectionMoveThisItemParams extends Equatable {
  final String name;
  const CreateCollectionMoveThisItemParams({required this.name});

  Map<String, dynamic> toJson() => {
        "name": name,
      };

  @override
  List<Object?> get props => [name];
}
