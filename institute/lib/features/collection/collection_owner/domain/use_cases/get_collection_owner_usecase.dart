import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:tmo_institution/features/collection/collection_owner/data/models/CollectionOwnerResponse.dart';
import 'package:tmo_institution/features/collection/collection_owner/domain/repositories/collection_owner_repository.dart';
import 'package:tmo_institution/features/collection/collection_owner/domain/use_cases/create_collection_owner_usecase.dart';
import '../../../../../core/error/failures.dart';
import '../../../../../core/usecases/usecase.dart';

class GetCollectionOwnerUsecase
    implements UseCase<CollectionOwnerResponse, CollectionCommonListParams> {
  final CollectionOwnerRepository repository;
  GetCollectionOwnerUsecase(this.repository);

  @override
  Future<Either<Failure, CollectionOwnerResponse>> call(
      CollectionCommonListParams params) async {
    return await repository.getCollectionOwner(params);
  }
}

class CollectionCommonListParams extends Equatable {
  final int page;
  final int pageSize;
  final String search;
  const CollectionCommonListParams(
      {required this.page, required this.pageSize, required this.search});

  Map<String, dynamic> toJson() =>
      {"page": page, "pageSize": pageSize, "search": search};

  @override
  List<Object?> get props => [page, pageSize, search];
}

class UpdateCommonListParams extends Equatable {
  final CreateCollectionOwnerParams updatedData;
  final int updateId;

  const UpdateCommonListParams(
      {required this.updatedData, required this.updateId});

  @override
  List<Object?> get props => [updatedData, updateId];
}
