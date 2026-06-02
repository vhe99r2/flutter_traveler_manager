import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:tmo_institution/features/collection/collection_sub_collection/data/models/createSubcollection/Create_subcollection_response.dart';
import 'package:tmo_institution/features/collection/collection_sub_collection/domain/repositories/sub_collection_list_repository.dart';
import '../../../../../../core/error/failures.dart';
import '../../../../../../core/usecases/usecase.dart';

class CreateSubcollectionUsecase
    implements UseCase<CreateSubcollectionResponse, CreateSubCollectionParams> {
  final SubCollectionListRepository repository;
  CreateSubcollectionUsecase(this.repository);

  @override
  Future<Either<Failure, CreateSubcollectionResponse>> call(
      CreateSubCollectionParams params) async {
    return await repository.createSubCollection(params);
  }
}

class CreateSubCollectionParams extends Equatable {
  final String subCollection;
  const CreateSubCollectionParams({required this.subCollection});

  Map<String, dynamic> toJson() => {
        "subCollection": subCollection,
      };

  @override
  List<Object?> get props => [subCollection];
}

class UpdateCollectionSubCollectionParams extends Equatable {
  final String subCollection;
  const UpdateCollectionSubCollectionParams({required this.subCollection});

  Map<String, dynamic> toJson() => {
        "subCollection": subCollection,
      };

  @override
  List<Object?> get props => [subCollection];
}
