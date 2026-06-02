import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:tmo_institution/features/collection/collection_acquisition/data/models/create_acquisition/Create_acquisition_response.dart';
import 'package:tmo_institution/features/collection/collection_acquisition/domain/repositories/collection_acquisition_repository.dart';
import '../../../../../../core/error/failures.dart';
import '../../../../../../core/usecases/usecase.dart';

class CreateCollectionAcquisitionUsecase
    implements
        UseCase<CreateCollectionAcquisitionResponse,
            CreateCollectionAcquisitionParams> {
  final CollectionAcquisitionRepository repository;
  CreateCollectionAcquisitionUsecase(this.repository);

  @override
  Future<Either<Failure, CreateCollectionAcquisitionResponse>> call(
      CreateCollectionAcquisitionParams params) async {
    return await repository.createCollectionAcquisition(params);
  }
}

class CreateCollectionAcquisitionParams extends Equatable {
  final String name;
  const CreateCollectionAcquisitionParams({required this.name});

  Map<String, dynamic> toJson() => {
        "name": name,
      };

  @override
  List<Object?> get props => [name];
}
