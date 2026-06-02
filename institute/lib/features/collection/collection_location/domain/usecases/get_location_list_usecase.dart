import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:tmo_institution/features/collection/collection_location/data/models/Collection_location_response.dart';
import 'package:tmo_institution/features/collection/collection_location/domain/repositories/collection_location_repository.dart';
import '../../../../../core/error/failures.dart';
import '../../../../../core/usecases/usecase.dart';

class GetLocationListUsecase
    implements UseCase<CollectionLocationResponse, CollectionCommonListParams> {
  final CollectionLocationRepository repository;
  GetLocationListUsecase(this.repository);

  @override
  Future<Either<Failure, CollectionLocationResponse>> call(
      CollectionCommonListParams params) async {
    return await repository.getLocationList(params);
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
