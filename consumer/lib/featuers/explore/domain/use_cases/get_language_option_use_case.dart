import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:geolocator/geolocator.dart';
import 'package:tmo/featuers/explore/data/models/invite_tmo_qr_response.dart';
import 'package:tmo/featuers/explore/data/models/near_by_location_response.dart';
import 'package:tmo/featuers/explore/data/models/payment_models/Generate_payment_intent_response.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../../data/models/available_purchage_options/GetAvailblePurchaseOptionsResponse.dart';
import '../../data/models/language_option/language_options_response.dart';
import '../../data/models/near_by_sites_response_model.dart';
import '../../data/models/tmo_site_near_by_location_response.dart';
import '../repositories/location_repository.dart';

class GetLanguageOptionUseCase  implements UseCase<LanguageOptionsResponse, GetLanguageOptionParams>{
  final LocationRepository repository;
  GetLanguageOptionUseCase(this.repository);
  Future<Either<Failure, LanguageOptionsResponse>> call(
      GetLanguageOptionParams params) async {
    return await repository.getLanguageOptions(params);
  }
}

class GetLanguageOptionParams  {
  final int tmoSiteId;
  final int languageId;
  final String contentType;

  GetLanguageOptionParams({
    required this.tmoSiteId,
    required this.languageId,
    required this.contentType
  });

  Map<String, dynamic> toJson() {
    return {
      'language_id':languageId,
      'content_type': contentType
    };
  }
}
