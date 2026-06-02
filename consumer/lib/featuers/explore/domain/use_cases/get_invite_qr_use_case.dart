import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:geolocator/geolocator.dart';
import 'package:tmo/featuers/explore/data/models/invite_tmo_qr_response.dart';
import 'package:tmo/featuers/explore/data/models/near_by_location_response.dart';

import '../../../../core/error/failures.dart';
import '../../data/models/invite_tmo_qr/invite_tmo_site_qr_reponse.dart';
import '../../data/models/near_by_sites_response_model.dart';
import '../../data/models/tmo_site_near_by_location_response.dart';
import '../repositories/location_repository.dart';

class GetInviteTmoQrUseCase {
  final LocationRepository repository;
  GetInviteTmoQrUseCase(this.repository);
  Future<Either<Failure, InviteTmoSiteQrResponse>> call(
      InviteTmoQrParams params) async {
    return await repository.getInviteTmoQr(params);
  }
}

class InviteTmoQrParams {
  final int tmoSiteId;
  final int ticketId;

  InviteTmoQrParams({
    required this.tmoSiteId,
    required this.ticketId,
  });

  Map<String, dynamic> toJson() {
    return {
      'tmoSiteId': tmoSiteId,
      'ticketId': ticketId,
    };
  }
}
