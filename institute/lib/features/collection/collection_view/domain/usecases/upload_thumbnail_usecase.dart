// usecases/add_thumbnail_usecases.dart
import 'dart:io';

import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:http_parser/http_parser.dart';
import 'package:mime/mime.dart';

import '../../../../../core/error/failures.dart';
import '../../../../signup/data/models/user/signup_response.dart';
import '../repositories/repositories.dart';

class AddThumbnailCollectionParams {
  final num collectionId;
  final File? files;

  AddThumbnailCollectionParams({
    required this.collectionId,
    required this.files,
  });

  Future<FormData> toFormData() async {
    String? mimeType = lookupMimeType(files?.path ?? "");
    MediaType? mediaType;
    if (mimeType != null) {
      final mimeParts = mimeType.split('/');
      if (mimeParts.length == 2) {
        mediaType = MediaType(
            mimeParts[0], mimeParts[1]); // e.g., MediaType('image', 'jpeg')
      }
    }
    return FormData.fromMap({
      'files': await MultipartFile.fromFile(
        files?.path ?? "",
        filename: 'thumbnail_${DateTime.now().millisecondsSinceEpoch}.jpg',
        contentType: mediaType
      ),
    });
  }
}

class AddThumbnailCollectionViewUsecase {
  final CollectionViewRepository repository;

  AddThumbnailCollectionViewUsecase( this.repository);

  Future<Either<Failure, SignupResponse>> call(
      AddThumbnailCollectionParams params) async {
    return await repository.onAddThumbnail(params);
  }
}