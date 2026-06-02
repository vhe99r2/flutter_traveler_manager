import 'dart:io';

import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:http_parser/http_parser.dart';
import 'package:mime/mime.dart';
import 'package:tmo/core/error/failures.dart';
import 'package:tmo/core/usecases/usecase.dart';
import 'package:tmo/featuers/travelers_item/data/models/add_travelers_response.dart';
import 'package:tmo/featuers/travelers_item/domain/repositories/repositories.dart';

class AddTravelersItemUsecase
    implements UseCase<AddTravelersItemResponse, AddTravelersItemParams> {
  final TravelersItemRepository repository;
  AddTravelersItemUsecase(this.repository);

  @override
  Future<Either<Failure, AddTravelersItemResponse>> call(
      AddTravelersItemParams params) {
    return repository.onUpdateTravelersItem(params, params.colleactionId);
  }
}

class AddTravelersItemParams {
  final int colleactionId;
  AddTravelersItemParams({required this.colleactionId});
  Future<FormData> toFormData() async {
    List<MultipartFile> imageMultipartFiles = [];

    return FormData.fromMap({
      'files': imageMultipartFiles,
    });
  }
}
