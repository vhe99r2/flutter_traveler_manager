import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:tmo_institution/features/collection/source/collelction_source_contact/data/models/Source_contact_list_response.dart';
import 'package:tmo_institution/features/collection/source/collelction_source_contact/domain/repositories/source_contact_repository.dart';
import '../../../../../../core/error/failures.dart';
import '../../../../../../core/usecases/usecase.dart';

class GetSourceContactListUsecase
    implements UseCase<SourceContactListResponse, SourceContactListParams> {
  final SourceContactRepository repository;
  GetSourceContactListUsecase(this.repository);

  @override
  Future<Either<Failure, SourceContactListResponse>> call(
      SourceContactListParams params) async {
    return await repository.getSourceContactList(params);
  }
}

class SourceContactListParams extends Equatable {
  final int page;
  final int pageSize;
  final String search;
  const SourceContactListParams(
      {required this.page, required this.pageSize, required this.search});

  Map<String, dynamic> toJson() => {
        "page": page,
        "pageSize": pageSize,
        "search": search,
        "source_type": "CONTACT"
      };

  @override
  List<Object?> get props => [page, pageSize, search];
}
