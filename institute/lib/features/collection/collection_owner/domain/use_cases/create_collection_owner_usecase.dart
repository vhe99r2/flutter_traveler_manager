import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:tmo_institution/features/collection/collection_owner/data/models/create_owner/Create_owner_response.dart';
import 'package:tmo_institution/features/collection/collection_owner/domain/repositories/collection_owner_repository.dart';
import '../../../../../../core/error/failures.dart';
import '../../../../../../core/usecases/usecase.dart';

class CreateCollectionOwnerUsecase
    implements
        UseCase<CreateCollectionOwnerResponse, CreateCollectionOwnerParams> {
  final CollectionOwnerRepository repository;
  CreateCollectionOwnerUsecase(this.repository);

  @override
  Future<Either<Failure, CreateCollectionOwnerResponse>> call(
      CreateCollectionOwnerParams params) async {
    return await repository.createCollectionOwner(params);
  }
}

class CreateCollectionOwnerParams extends Equatable {
  final String name;
  const CreateCollectionOwnerParams({required this.name});

  Map<String, dynamic> toJson() => {
        "name": name,
      };

  @override
  List<Object?> get props => [name];
}
