import 'dart:io';

import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:http_parser/http_parser.dart';
import 'package:mime/mime.dart';
import 'package:tmo_institution/core/error/failures.dart';
import 'package:tmo_institution/core/usecases/usecase.dart';
import 'package:tmo_institution/features/collection/collection_attachment/data/models/add_attachment_response.dart';
import 'package:tmo_institution/features/collection/collection_attachment/domain/repositories/repositories.dart';

class AddAttachmentCollectionUsecase
    implements UseCase<AddAttachmentResponse, AddAttachmentCollectionParams> {
  final CollectionAttachmentRepository repository;
  AddAttachmentCollectionUsecase(this.repository);

  @override
  Future<Either<Failure, AddAttachmentResponse>> call(
      AddAttachmentCollectionParams params) {
    return repository.onUpdateAttachment(params, params.colleactionId);
  }
}

class AddAttachmentCollectionParams {
  final List<File> files;
  final int colleactionId;
  AddAttachmentCollectionParams(
      {required this.colleactionId, required this.files});
  Future<FormData> toFormData() async {
    List<MultipartFile> imageMultipartFiles = [];
    for (File image in files) {
      String fileName = image.path.split('/').last;
      String? mimeType = lookupMimeType(image.path);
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
        await MultipartFile.fromFile(image.path,
            filename: fileName, contentType: mediaType),
      );
    }

    return FormData.fromMap({
      'files': imageMultipartFiles,
    });
  }
}
