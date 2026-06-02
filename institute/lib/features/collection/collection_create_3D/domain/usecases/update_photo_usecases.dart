import 'dart:io';

import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:http_parser/http_parser.dart';
import 'package:mime/mime.dart';
import 'package:tmo_institution/core/error/failures.dart';
import 'package:tmo_institution/core/usecases/usecase.dart';
import 'package:tmo_institution/features/collection/collection_create_3D/domain/repositories/repositories.dart';
import 'package:tmo_institution/features/collection/collection_view/data/models/addPhoto_response.dart';
import 'package:tmo_institution/features/collection/collection_view/domain/usecases/update_photo_usecases.dart';

import '../../data/models/CreateThreeDImage/UploadImageForThreeDResponse.dart';

class AddPhotoCollectionCreateThreeDimensionUsecase
    implements UseCase<UploadImageForThreeDResponse, AddPhotoThreeDParams> {
  final CollectionCreateThreeDimensionRepository repository;
  AddPhotoCollectionCreateThreeDimensionUsecase(this.repository);

  @override
  Future<Either<Failure, UploadImageForThreeDResponse>> call(
      AddPhotoThreeDParams params) {
    print("image id ${params.imageId}");
    return repository.onUpdatePhoto(params);
  }
}

class AddPhotoThreeDParams {
  final File? files;
  final int? imageId;
  AddPhotoThreeDParams({this.imageId, this.files});
  Future<FormData> toFormData() async {
    List<MultipartFile> imageMultipartFiles = [];
    if (files != null) {
      String fileName = files!.path.split('/').last;
      String? mimeType = lookupMimeType(files!.path);
      MediaType? mediaType;

      // If MIME type is found, convert it to MediaType
      if (mimeType != null) {
        final mimeParts = mimeType.split('/');
        if (mimeParts.length == 2) {
          mediaType = MediaType(
              mimeParts[0], mimeParts[1]); // e.g., MediaType('image', 'jpeg')
        }
      }
      imageMultipartFiles.add(
        await MultipartFile.fromFile(files!.path,
            filename: fileName, contentType: mediaType),
      );
    } else {
      print("image  $imageId");
    }

    FormData formData;

    // if (imageMultipartFiles.isNotEmpty) {
    //   formData = FormData.fromMap({
    //     'file': imageMultipartFiles,
    //     'collection_image_id': imageId,
    //   });
    // } else {
    //   formData = FormData.fromMap({
    //     'file': [],
    //     'collection_image_id': imageId,
    //   });
    // }
    // final Map<String, dynamic> formDataMap = {};
    // if (imageMultipartFiles.isNotEmpty) {
    //   formDataMap['file'] = imageMultipartFiles.first;
    // }
    // if (imageId != null) {
    //   formDataMap['collection_image_id'] = imageId;
    // }
    // formData = FormData.fromMap(formDataMap);

    if (imageMultipartFiles.isNotEmpty) {
      formData = FormData.fromMap({
        'file': imageMultipartFiles,
        'collection_image_id': imageId,
      });
    } else {
      formData = FormData.fromMap({
        'file': [],
        'collection_image_id': imageId,
      });
    }
    return formData;
  }
}
