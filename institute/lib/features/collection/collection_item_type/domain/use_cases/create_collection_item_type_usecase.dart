import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:tmo_institution/features/collection/collection_item_type/domain/repositories/collection_item_type_repository.dart';
import '../../../../../../core/error/failures.dart';
import '../../../../../../core/usecases/usecase.dart';
import '../../data/models/create_item_type/CreateCollectionItemTypeResponse.dart';

class CreateCollectionItemTypeUseCase
    implements
        UseCase<CreateCollectionItemTypeResponse,
            CreateCollectionItemTypeParams> {
  final CollectionItemTypeRepository repository;
  CreateCollectionItemTypeUseCase(this.repository);

  @override
  Future<Either<Failure, CreateCollectionItemTypeResponse>> call(
      CreateCollectionItemTypeParams params) async {
    return await repository.createCollectionItemType(params);
  }
}

class CreateCollectionItemTypeParams extends Equatable {
  final String condition;
  const CreateCollectionItemTypeParams({required this.condition});

  Map<String, dynamic> toJson() => {
        "name": condition,
      };

  @override
  List<Object?> get props => [condition];
}
