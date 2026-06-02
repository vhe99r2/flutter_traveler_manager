import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:geolocator/geolocator.dart';
import 'package:tmo/featuers/explore/data/models/invite_tmo_qr_response.dart';
import 'package:tmo/featuers/explore/data/models/near_by_location_response.dart';
import 'package:tmo/featuers/explore/data/models/payment_models/Generate_payment_intent_response.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../../data/models/near_by_sites_response_model.dart';
import '../../data/models/tmo_site_near_by_location_response.dart';
import '../repositories/location_repository.dart';

class GeneratePaymentIntentUseCase  implements UseCase<GeneratePaymentIntentResponse, GeneratePaymentIntentParams>{
  final LocationRepository repository;
  GeneratePaymentIntentUseCase(this.repository);
  Future<Either<Failure, GeneratePaymentIntentResponse>> call(
      GeneratePaymentIntentParams params) async {
    return await repository.generatePaymentIntent(params);
  }
}

class GeneratePaymentIntentParams {
  final int tmoSiteId;
  final String experienceType;
  final int adults;
  final int childrens;
  final int languageId;

  GeneratePaymentIntentParams({
    required this.tmoSiteId,
    required this.adults,
    required this.childrens,
    required this.experienceType,
    required this.languageId
  });

  Map<String, dynamic> toJson() {
    return {
      'adults': adults,
      'childrens': childrens,
      'type': experienceType,
      'language':languageId
    };
  }
}
