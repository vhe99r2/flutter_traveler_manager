import 'dart:io';

import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:tmo/core/error/failures.dart';
import 'package:tmo/core/usecases/usecase.dart';
import 'package:tmo/featuers/organizationView/organizations_item/data/models/organizations_user/OrganizationsItemResponse.dart';
import 'package:tmo/featuers/organizationView/organizations_item/domain/repositories/repositories.dart';

class GetOrganizationsItemUsecases
    implements UseCase<OrganizationsItemResponse, GetOrganizationsParam> {
  final OrganizationsItemRepository repository;
  GetOrganizationsItemUsecases(this.repository);

  @override
  Future<Either<Failure, OrganizationsItemResponse>> call(
      GetOrganizationsParam params) {
    return repository.getOrganizationsItem(params);
  }
}

class GetOrganizationsParam extends Equatable {
  final String page;
  final String limit;
  final String search;

  const GetOrganizationsParam(
      {required this.page, required this.limit, required this.search});

  Map<String, dynamic> toJson() =>
      {"page": page, "limit": limit, "search": search};

  @override
// TODO: implement props
  List<Object?> get props => [page, limit, search];
}
