import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:tmo_institution/features/signup/data/models/yourRole/your_role_data.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../../data/models/organizationTypes/organization_types_response.dart';
import '../repositories/signup_repository.dart';

class GetOrganizationTypesUsecase implements UseCase<OrganizationTypesResponse, NoParams> {
  final SignupRepository repository;
  GetOrganizationTypesUsecase(this.repository);

  @override
  Future<Either<Failure, OrganizationTypesResponse>> call(NoParams params) async {
    return await repository.getOrganizationTypes(params);
  }
}


class OrganizationTypeParams extends Equatable {
  final int page;
  final int pageSize;

  const OrganizationTypeParams(
      {required this.page, required this.pageSize,});


  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['page'] = page;
    map['limit'] = pageSize;

    return map;
  }

  @override
  List<Object?> get props => [page, pageSize];
}


