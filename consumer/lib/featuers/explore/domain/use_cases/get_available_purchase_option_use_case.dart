import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:geolocator/geolocator.dart';
import 'package:tmo/featuers/explore/data/models/invite_tmo_qr_response.dart';
import 'package:tmo/featuers/explore/data/models/near_by_location_response.dart';
import 'package:tmo/featuers/explore/data/models/payment_models/Generate_payment_intent_response.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../../data/models/available_purchage_options/GetAvailblePurchaseOptionsResponse.dart';
import '../../data/models/near_by_sites_response_model.dart';
import '../../data/models/tmo_site_near_by_location_response.dart';
import '../repositories/location_repository.dart';

class GetAvailablePurchaseOptionUseCase  implements UseCase<GetAvailblePurchaseOptionsResponse, GetAvailablePurchaseOptionParams>{
  final LocationRepository repository;
  GetAvailablePurchaseOptionUseCase(this.repository);
  Future<Either<Failure, GetAvailblePurchaseOptionsResponse>> call(
      GetAvailablePurchaseOptionParams params) async {
    return await repository.getAvailablePurchaseOption(params);
  }
}

class GetAvailablePurchaseOptionParams  {
  final int tmoSiteId;
  final int adults;
  final int childrens;

  GetAvailablePurchaseOptionParams({
    required this.tmoSiteId,
    required this.adults,
    required this.childrens,
  });

  Map<String, dynamic> toJson() {
    return {
      'adult': adults,
      'children': childrens,
      'site_id': tmoSiteId
    };
  }
}
