import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:geolocator/geolocator.dart';
import 'package:tmo/featuers/explore/data/models/near_by_location_response.dart';

import '../../../../core/error/failures.dart';
import '../../../signup/data/models/user/signup_response.dart';
import '../../data/models/invite_site_contact/Invite_site_contact_response.dart';
import '../../data/models/near_by_sites_response_model.dart';
import '../../data/models/tmo_site_near_by_location_response.dart';
import '../repositories/location_repository.dart';

class SmsNotificationShareInviteUseCase {
  final LocationRepository repository;
  SmsNotificationShareInviteUseCase(this.repository);
  Future<Either<Failure, SignupResponse>> call(
      SmsNotificationShareInviteParam params) async {
    return await repository.smsNotificationShareInvite(params);
  }
}

class SmsNotificationShareInviteParam {
  final int tmoSiteId;
  final String receiverPhone;
  final String type;


  SmsNotificationShareInviteParam({
    required this.tmoSiteId,
    required this.receiverPhone,
    required this.type,
  });

  Map<String, dynamic> toJson() {
    return {
      'organization_tmo_site_id': tmoSiteId,
      'type':type,
      'receiver_phone':receiverPhone,
    };
  }
}

