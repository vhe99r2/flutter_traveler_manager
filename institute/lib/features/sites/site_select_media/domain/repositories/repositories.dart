import 'package:dartz/dartz.dart';
import 'package:tmo_institution/core/error/failures.dart';
import 'package:tmo_institution/features/sites/site_select_media/data/models/ImageToVideoConvertReponse.dart';
import 'package:tmo_institution/features/sites/site_select_media/data/models/OrganizationSiteImagesResponse.dart';
import 'package:tmo_institution/features/sites/site_select_media/data/models/OrganizationSiteObjects.dart';
import 'package:tmo_institution/features/sites/site_select_media/data/models/site_select_media/Generate_image_site_select_media_detail_response%20copy.dart';
import 'package:tmo_institution/features/sites/site_select_media/data/models/site_select_media/Site_select_media_detail_response.dart';
import 'package:tmo_institution/features/sites/site_select_media/domain/usecases/get_generate_image_video_usecases.dart';
import 'package:tmo_institution/features/sites/site_select_media/domain/usecases/usecases.dart';

import '../../data/models/OrganizationSiteVideosResponse.dart';

abstract class SiteSelectMediaRepository {
  Future<Either<Failure, GenerateImageSiteSelectMediaResponse>> onSubmit(
      CreateSiteSelectMediaParams params);
  Future<Either<Failure, OrganizationSiteImagesResponse>> onGetSiteImages();
  Future<Either<Failure, OrganizationSiteVideosResponse>> onGetSiteVideos();
  Future<Either<Failure, OrganizationSiteObjects>> onGetSiteObjects();
  Future<Either<Failure, SiteSelectMediaDetailResponse>>
      onGetSiteSelectMediaDetailId(int id);
  Future<Either<Failure, ImageToVideoConvertReponse>> onGenerateImageVideo(
      GenerateImageVideoSelectMediaParams params);
}
