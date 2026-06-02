import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:tmo/core/error/failures.dart';
import 'package:tmo/core/usecases/usecase.dart';
import 'package:tmo/featuers/organizationView/organization_detail/data/models/get_organization_detail_response.dart';
import 'package:tmo/featuers/organizationView/organization_detail/domain/repositories/repositories.dart';

class GetOrganizationDetailUsecase
    implements
        UseCase<GetOrganizationDetailResponse, GetOrganizationDetailParams> {
  final OrganizationDetailRepository repository;
  GetOrganizationDetailUsecase(this.repository);

  @override
  Future<Either<Failure, GetOrganizationDetailResponse>> call(
      GetOrganizationDetailParams params) {
    return repository.onGetOrganizationDetail(params, params.organizationId);
  }
}

class GetOrganizationDetailParams {
  final int organizationId;
  GetOrganizationDetailParams({required this.organizationId});
  Future<FormData> toFormData() async {
    List<MultipartFile> imageMultipartFiles = [];

    return FormData.fromMap({
      'files': imageMultipartFiles,
    });
  }
}
