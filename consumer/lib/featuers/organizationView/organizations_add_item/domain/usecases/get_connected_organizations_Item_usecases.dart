import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:tmo/core/error/failures.dart';
import 'package:tmo/core/usecases/usecase.dart';
import 'package:tmo/featuers/organizationView/organizations_add_item/data/models/organizations_user/OrganizationsItemResponse.dart';
import 'package:tmo/featuers/organizationView/organizations_add_item/domain/repositories/repositories.dart';

class GetOrganizationsAddItemUsecases
    implements UseCase<OrganizationsAddItemResponse, GetOrganizationsAddParam> {
  final OrganizationsAddItemRepository repository;
  GetOrganizationsAddItemUsecases(this.repository);

  @override
  Future<Either<Failure, OrganizationsAddItemResponse>> call(
      GetOrganizationsAddParam params) {
    return repository.getOrganizationsAddItem(params);
  }
}

class GetOrganizationsAddParam extends Equatable {
  final String page;
  final String limit;
  final String search;

  const GetOrganizationsAddParam(
      {required this.page, required this.limit, required this.search});

  Map<String, dynamic> toJson() =>
      {"page": page, "limit": limit, "search": search};

  @override
// TODO: implement props
  List<Object?> get props => [page, limit, search];
}
