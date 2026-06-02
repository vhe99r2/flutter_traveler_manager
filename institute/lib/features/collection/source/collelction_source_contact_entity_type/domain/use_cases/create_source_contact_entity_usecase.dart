import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:tmo_institution/features/collection/source/collelction_source_contact_entity_type/data/models/createContactEntity/Create_source_contact_entity_response.dart';
import 'package:tmo_institution/features/collection/source/collelction_source_contact_entity_type/domain/repositories/source_contact_entity_repository.dart';
import '../../../../../../../core/error/failures.dart';
import '../../../../../../../core/usecases/usecase.dart';

class CreateSourceContactEntityUsecase
    implements
        UseCase<CreateSourceContactEntityResponse,
            CreateSourceContactEntityParams> {
  final SourceContactEntityRepository repository;
  CreateSourceContactEntityUsecase(this.repository);

  @override
  Future<Either<Failure, CreateSourceContactEntityResponse>> call(
      CreateSourceContactEntityParams params) async {
    return await repository.createSourceContactEntity(params);
  }
}

class CreateSourceContactEntityParams extends Equatable {
  final String name;
  final bool isContact;
  const CreateSourceContactEntityParams(
      {required this.name, required this.isContact});

  Map<String, dynamic> toJson() => {
        "name": name,
      };

  @override
  List<Object?> get props => [
        name,
      ];
}
