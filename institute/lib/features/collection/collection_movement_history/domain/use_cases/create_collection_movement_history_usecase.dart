import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:tmo_institution/features/collection/collection_movement_history/data/models/create_movement_history/Create_movement_history_response.dart';
import 'package:tmo_institution/features/collection/collection_movement_history/domain/repositories/collection_movement_history_repository.dart';
import '../../../../../../core/error/failures.dart';
import '../../../../../../core/usecases/usecase.dart';

class CreateCollectionMovementHistoryUsecase
    implements
        UseCase<CreateCollectionMovementHistoryResponse,
            CreateCollectionMovementHistoryParams> {
  final CollectionMovementHistoryRepository repository;
  CreateCollectionMovementHistoryUsecase(this.repository);

  @override
  Future<Either<Failure, CreateCollectionMovementHistoryResponse>> call(
      CreateCollectionMovementHistoryParams params) async {
    return await repository.createCollectionMovementHistory(params);
  }
}

class CreateCollectionMovementHistoryParams extends Equatable {
  final String name;
  const CreateCollectionMovementHistoryParams({required this.name});

  Map<String, dynamic> toJson() => {
        "name": name,
      };

  @override
  List<Object?> get props => [name];
}
