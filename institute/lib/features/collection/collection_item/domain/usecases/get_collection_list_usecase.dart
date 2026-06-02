import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';

import '../../../../../core/error/failures.dart';
import '../../../../../core/usecases/usecase.dart';
import '../../data/models/Collection_response.dart';
import '../repositories/collection_item_repository.dart';

class GetCollectionListUsecase
    implements UseCase<CollectionResponse, CollectionListParams> {
  final CollectionItemRepository repository;
  GetCollectionListUsecase(this.repository);

  @override
  Future<Either<Failure, CollectionResponse>> call(
      CollectionListParams params) async {
    return await repository.getCollectionList(params);
  }
}

class CollectionListParams extends Equatable {
  final int organizationSubcollectionId;
  final int page;
  final int pageSize;
  final String search;
  final String startDate;
  final String endData;
  final String sortBy;
  final String sortOrder;
  const CollectionListParams(
      {required this.organizationSubcollectionId,
      required this.page,
      required this.pageSize,
      required this.search,
      required this.startDate,
      required this.endData,
      required this.sortBy,
      required this.sortOrder});

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['organization_subcollection_id'] = organizationSubcollectionId;
    map['page'] = page;
    map['pageSize'] = pageSize;
    // if(search.isNotEmpty){
    //   map['source_name'] =search;
    // }

    if (search.isNotEmpty) {
      map['search'] = search;
    }
    if (startDate.isNotEmpty) {
      map['start_date'] = startDate;
    }
    if (endData.isNotEmpty) {
      map['end_date'] = endData;
    }

    if (sortBy.isNotEmpty) {
      map['sortBy'] = sortBy;
    }
    if (sortOrder.isNotEmpty) {
      map['sort_order'] = sortOrder;
    }

    return map;
  }

  @override
  List<Object?> get props =>
      [page, pageSize, search, startDate, endData, sortBy, sortOrder];
}
