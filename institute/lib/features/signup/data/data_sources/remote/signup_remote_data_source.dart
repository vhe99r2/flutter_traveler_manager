import 'package:dio/dio.dart';
import 'package:tmo_institution/core/error/failures.dart';
import 'package:tmo_institution/features/signup/data/models/collectionSize/Collection_size_response.dart';
import 'package:tmo_institution/features/signup/data/models/companySize/CompanySizeResponse.dart';
import 'package:tmo_institution/features/signup/data/models/primaryUseOfApp/primary_use_of_app_response.dart';
import 'package:tmo_institution/features/signup/data/models/yourRole/your_role_response.dart';
import '../../../../../core/constant/strings.dart';
import '../../../../../core/usecases/usecase.dart';
import '../../../../signup/domain/use_cases/institution_sign_up_usecase.dart';
import '../../../domain/use_cases/get_organization_types_usecase.dart';
import '../../models/organizationTypes/organization_types_response.dart';
import '../../models/user/signup_response.dart';

abstract class SignupRemoteDataSource {
  Future<SignupResponse> signUp(SignUpParams params);
  Future<CompanySizeResponse> getCompanySize();
  Future<CollectionSizeResponse> getCollectionSize();
  Future<PrimaryUseOfAppResponse> getPrimaryUseOfApp();
  Future<YourRoleResponse> getYourRole();
  Future<OrganizationTypesResponse> getOrganizationTypes(NoParams params);
}

class SignupRemoteDataSourceImpl implements SignupRemoteDataSource {
  final Dio client;
  SignupRemoteDataSourceImpl({required this.client});

  @override
  Future<SignupResponse> signUp(SignUpParams params) async {
    try {
      final response =
          await client.post('/organization/signup', data: params.toJson());
      final authData = SignupResponse.fromJson(response.data);
      return authData;
    } catch (e) {
      if (e is DioException) {
        if (e.response?.statusCode == 404) {
          var errorMessage = e.response?.data['message'];
          throw ExceptionFailure(errorMessage);
        } else if (e.response?.statusCode == 401) {
          var errorMessage = e.response?.data['message'];
          throw ExceptionFailure(errorMessage);
        } else if (e.response?.statusCode == 400) {
          var errorMessage = e.response?.data['message'];
          throw ExceptionFailure(errorMessage);
        } else {
          var errorMessage = e.response?.data['message'];
          throw ExceptionFailure(errorMessage);
        }
      } else {
        throw ServerFailure(unKnowErrorMessage);
      }
    }
  }

  @override
  Future<CompanySizeResponse> getCompanySize() async {
    try {
      client.options.headers[NeedAuth] = false;
      final response = await client.get('/organization/company-size');

      final authData = CompanySizeResponse.fromJson(response.data);
      return authData;
    } catch (e) {
      if (e is DioException) {
        if (e.response?.statusCode == 404) {
          var errorMessage = e.response?.data['message'];
          throw ExceptionFailure(errorMessage);
        } else if (e.response?.statusCode == 401) {
          var errorMessage = e.response?.data['message'];
          throw ExceptionFailure(errorMessage);
        } else if (e.response?.statusCode == 400) {
          var errorMessage = e.response?.data['message'];
          throw ExceptionFailure(errorMessage);
        } else {
          var errorMessage = e.response?.data['message'];
          throw ExceptionFailure(errorMessage);
        }
      } else {
        throw ServerFailure(unKnowErrorMessage);
      }
    }
  }

  @override
  Future<CollectionSizeResponse> getCollectionSize() async {
    try {
      client.options.headers[NeedAuth] = false;
      final response = await client.get('/organization/collection-size');
      final authData = CollectionSizeResponse.fromJson(response.data);
      return authData;
    } catch (e) {
      if (e is DioException) {
        if (e.response?.statusCode == 404) {
          var errorMessage = e.response?.data['message'];
          throw ExceptionFailure(errorMessage);
        } else if (e.response?.statusCode == 401) {
          var errorMessage = e.response?.data['message'];
          throw ExceptionFailure(errorMessage);
        } else if (e.response?.statusCode == 400) {
          var errorMessage = e.response?.data['message'];
          throw ExceptionFailure(errorMessage);
        } else {
          var errorMessage = e.response?.data['message'];
          throw ExceptionFailure(errorMessage);
        }
      } else {
        throw ServerFailure(unKnowErrorMessage);
      }
    }
  }

  @override
  Future<PrimaryUseOfAppResponse> getPrimaryUseOfApp() async {
    try {
      client.options.headers[NeedAuth] = false;
      final response = await client.get('/organization/primary-use');
      final authData = PrimaryUseOfAppResponse.fromJson(response.data);
      return authData;
    } catch (e) {
      if (e is DioException) {
        if (e.response?.statusCode == 404) {
          var errorMessage = e.response?.data['message'];
          throw ExceptionFailure(errorMessage);
        } else if (e.response?.statusCode == 401) {
          var errorMessage = e.response?.data['message'];
          throw ExceptionFailure(errorMessage);
        } else if (e.response?.statusCode == 400) {
          var errorMessage = e.response?.data['message'];
          throw ExceptionFailure(errorMessage);
        } else {
          var errorMessage = e.response?.data['message'];
          throw ExceptionFailure(errorMessage);
        }
      } else {
        throw ServerFailure(unKnowErrorMessage);
      }
    }
  }

  @override
  Future<YourRoleResponse> getYourRole() async {
    try {
      client.options.headers[NeedAuth] = false;
      final response = await client.get('/organization/admin-role-list');
      final authData = YourRoleResponse.fromJson(response.data);
      return authData;
    } catch (e) {
      if (e is DioException) {
        if (e.response?.statusCode == 404) {
          var errorMessage = e.response?.data['message'];
          throw ExceptionFailure(errorMessage);
        } else if (e.response?.statusCode == 401) {
          var errorMessage = e.response?.data['message'];
          throw ExceptionFailure(errorMessage);
        } else if (e.response?.statusCode == 400) {
          var errorMessage = e.response?.data['message'];
          throw ExceptionFailure(errorMessage);
        } else {
          var errorMessage = e.response?.data['message'];
          throw ExceptionFailure(errorMessage);
        }
      } else {
        throw ServerFailure(unKnowErrorMessage);
      }
    }
  }

  @override
  Future<OrganizationTypesResponse> getOrganizationTypes(NoParams params) async{
    try {
      client.options.headers[NeedAuth] = false;
      final response = await client.get('/organization-type',queryParameters: {"page":1,"limit":100});
      print("data --ddd----> ${response.data}");
      final authData = OrganizationTypesResponse.fromJson(response.data);

      return authData;
    } catch (e) {
      print("error =----- $e");
      if (e is DioException) {
        if (e.response?.statusCode == 404) {
          var errorMessage = e.response?.data['message'];
          throw ExceptionFailure(errorMessage);
        } else if (e.response?.statusCode == 401) {
          var errorMessage = e.response?.data['message'];
          throw ExceptionFailure(errorMessage);
        } else if (e.response?.statusCode == 400) {
          var errorMessage = e.response?.data['message'];
          throw ExceptionFailure(errorMessage);
        } else {
          var errorMessage = e.response?.data['message'];
          throw ExceptionFailure(errorMessage);
        }
      } else {
        throw ServerFailure(unKnowErrorMessage);
      }
    }
}
}
