import 'package:dartz/dartz.dart';
import 'package:tmo_institution/features/collection/source/collelction_source_contact/data/models/Source_contact_list_response.dart';
import 'package:tmo_institution/features/collection/source/collelction_source_contact/domain/repositories/source_contact_repository.dart';
import 'package:tmo_institution/features/collection/source/collelction_source_contact/domain/use_cases/create_source_contact_usecase.dart';
import 'package:tmo_institution/features/collection/source/collelction_source_contact/domain/use_cases/get_source_contact_list_usecase.dart';
import 'package:tmo_institution/features/collection/source/collelction_source_contact/data/data_sources/remote/source_contact_remote_data_source.dart';
import 'package:tmo_institution/features/collection/source/collelction_source_contact/data/models/createContactEntity/Create_source_contact_response.dart';
import 'package:tmo_institution/features/collection/source/collelction_source_contact/data/models/createContactEntity/update_source_contact_respose.dart';

import '../../../../../../core/constant/strings.dart';
import '../../../../../../core/error/failures.dart';
import '../../../../../../core/network/network_info.dart';

typedef _DataSourceContactChooser = Future<SourceContactListResponse>
    Function();
typedef _CreateDataSourceContactChooser = Future<CreateSourceContactResponse>
    Function();
typedef _UpdateDataSourceContactChooser = Future<UpdateSourceContactResponse>
    Function();

class SourceContactRepositoryImpl implements SourceContactRepository {
  final SourceContactRemoteDataSourceContact remoteDataSourceContact;
  final NetworkInfo networkInfo;

  SourceContactRepositoryImpl({
    required this.remoteDataSourceContact,
    required this.networkInfo,
  });

  Future<Either<Failure, SourceContactListResponse>> _authenticate(
    _DataSourceContactChooser getDataSourceContact,
  ) async {
    if (await networkInfo.isConnected) {
      try {
        final remoteResponse = await getDataSourceContact();
        return Right(remoteResponse);
      } on Failure catch (failure) {
        return Left(failure);
      }
    } else {
      return Left(NetworkFailure(
          "No internet connection. Please check your Wi-Fi or network and try again."));
    }
  }

  @override
  Future<Either<Failure, SourceContactListResponse>> getSourceContactList(
      SourceContactListParams params) async {
    if (await networkInfo.isConnected) {
      return await _authenticate(() {
        return remoteDataSourceContact.getSourceContactList(params);
      });
    } else {
     
      return Left(NetworkFailure(networkErrorMessage));
    }
  }

  Future<Either<Failure, CreateSourceContactResponse>> _createSourceContact(
    _CreateDataSourceContactChooser getDataSourceContact,
  ) async {
    if (await networkInfo.isConnected) {
      try {
        final remoteResponse = await getDataSourceContact();
        return Right(remoteResponse);
      } on Failure catch (failure) {
        return Left(failure);
      }
    } else {
      return Left(NetworkFailure(
          "No internet connection. Please check your Wi-Fi or network and try again."));
    }
  }

  @override
  Future<Either<Failure, CreateSourceContactResponse>> createSourceContact(
      CreateSourceContactParams params) async {
    if (await networkInfo.isConnected) {
      return await _createSourceContact(() {
        return remoteDataSourceContact.createSourceContactData(params);
      });
    } else {
     
      return Left(NetworkFailure(networkErrorMessage));
    }
  }

  @override
  Future<Either<Failure, UpdateSourceContactResponse>> updateSourceContact(
      CreateSourceContactParams params, int updateId) async {
    if (await networkInfo.isConnected) {
      return await _updateSourceContact(() {
        return remoteDataSourceContact.updateSourceContactData(
            params, updateId);
      });
    } else {
     
      return Left(NetworkFailure(networkErrorMessage));
    }
  }

  Future<Either<Failure, UpdateSourceContactResponse>> _updateSourceContact(
    _UpdateDataSourceContactChooser getDataSourceContact,
  ) async {
    if (await networkInfo.isConnected) {
      try {
        final remoteResponse = await getDataSourceContact();
        return Right(remoteResponse);
      } on Failure catch (failure) {
        return Left(failure);
      }
    } else {
      return Left(NetworkFailure(
          "No internet connection. Please check your Wi-Fi or network and try again."));
    }
  }

  @override
  Future<Either<Failure, CreateSourceContactResponse>> deleteSourceContact(
      int deleteId) async {
    if (await networkInfo.isConnected) {
      return await _deleteSourceContact(() {
        return remoteDataSourceContact.deleteSourceContactData(deleteId);
      });
    } else {
     
      return Left(NetworkFailure(networkErrorMessage));
    }
  }

  Future<Either<Failure, CreateSourceContactResponse>> _deleteSourceContact(
    _CreateDataSourceContactChooser getDataSourceContact,
  ) async {
    if (await networkInfo.isConnected) {
      try {
        final remoteResponse = await getDataSourceContact();
        return Right(remoteResponse);
      } on Failure catch (failure) {
        return Left(failure);
      }
    } else {
      return Left(NetworkFailure(
          "No internet connection. Please check your Wi-Fi or network and try again."));
    }
  }
}
