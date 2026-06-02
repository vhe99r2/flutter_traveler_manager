import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:tmo/featuers/favorites/domain/repositories/favourites_repository.dart';
import 'package:tmo/featuers/saved_item/data/models/SavePhotoResponse.dart';
import 'package:tmo/featuers/saved_item/domain/repositories/save_photo_repository.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../../../explore/data/models/tmo_site_near_by_items.dart';
import '../../../explore/data/models/tmo_site_near_by_location_response.dart';

class GetSavePhotoUsecase implements UseCase<SavePhotoResponse, GetSavePhotoParams> {
  final SavePhotoRepository repository;
  GetSavePhotoUsecase(this.repository);
  @override
  Future<Either<Failure, SavePhotoResponse>> call(GetSavePhotoParams params) async {
    return await repository.getSavePhoto(params);
  }
}

class GetSavePhotoParams extends Equatable {
  final String page;
  final String limit;
  final String search;

  const GetSavePhotoParams({
    required this.page,
    required this.limit,
    required this.search
  });

  Map<String, dynamic> toJson() =>
      {"page": page, "pageSize": limit, "search": search};

  @override
  // TODO: implement props
  List<Object?> get props =>  [page, limit, search];
}