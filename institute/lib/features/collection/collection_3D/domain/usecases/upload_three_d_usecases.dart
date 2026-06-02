import 'dart:io';

import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:http_parser/http_parser.dart';
import 'package:mime/mime.dart';
import 'package:tmo_institution/core/error/failures.dart';
import 'package:tmo_institution/core/usecases/usecase.dart';

import 'package:tmo_institution/features/collection/collection_3D/domain/repositories/repositories.dart';

import '../../data/models/Upload_three_d_response.dart';


class UploadThreeDUsecases
    implements UseCase<UploadThreeDResponse, UploadThreeDimensionParams> {
  final CollectionThreeDimensionRepository repository;
  UploadThreeDUsecases(this.repository);

  @override
  Future<Either<Failure, UploadThreeDResponse>> call(
      UploadThreeDimensionParams params) {
    return repository.onUpload3dObject(params);
  }
}

class UploadThreeDimensionParams {
  final File  file;

  UploadThreeDimensionParams({ required this.file});
  Future<FormData> toFormData() async {
    List<MultipartFile> imageMultipartFiles = [];
      String fileName = file.path.split('/').last;
      imageMultipartFiles.add(
        await MultipartFile.fromFile(file.path,
            filename: fileName),
      );

    return FormData.fromMap({
      'file': imageMultipartFiles.first,
    });
  }
}
