import 'package:dartz/dartz.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:in_app_purchase/in_app_purchase.dart';
import 'package:tmo/featuers/explore/data/models/defaulte_location/defaulte_location_response.dart';
import 'package:tmo/featuers/explore/data/models/invite_tmo_qr_response.dart';
import 'package:tmo/featuers/explore/data/models/payment_models/Generate_payment_intent_response.dart';
import 'package:tmo/featuers/explore/data/models/verifyPayment/verify_payment_response.dart';
import 'package:tmo/featuers/explore/domain/use_cases/generate_payment_intent_use_case.dart';
import 'package:tmo/featuers/explore/domain/use_cases/get_available_purchase_option_use_case.dart';
import 'package:tmo/featuers/explore/domain/use_cases/get_invite_enmail_use_case.dart';
import 'package:tmo/featuers/explore/domain/use_cases/get_invite_qr_use_case.dart';
import 'package:tmo/featuers/explore/domain/use_cases/get_language_option_use_case.dart';
import 'package:tmo/featuers/explore/domain/use_cases/get_near_by_sites_use_case.dart';
import 'package:tmo/featuers/explore/domain/use_cases/search_by_photo_album_name_usecase.dart';
import 'package:tmo/featuers/explore/domain/use_cases/sms_notification_share_invite_use_case.dart';
import '../../../../core/error/failures.dart';
import '../../../signup/data/models/user/signup_response.dart';
import '../../data/models/available_purchage_options/GetAvailblePurchaseOptionsResponse.dart';
import '../../data/models/invite_site_contact/Invite_site_contact_response.dart';
import '../../data/models/invite_tmo_qr/invite_tmo_site_qr_reponse.dart';
import '../../data/models/language_option/language_options_response.dart';
import '../../data/models/site_encription/site_encription_response.dart';
import '../../data/models/ticket_invite_response.dart';
import '../../data/models/tmo_site_near_by_location_response.dart';
import '../use_cases/check_payment_status_usecase.dart';
import '../use_cases/share_site_enmail_use_case.dart';
import '../use_cases/verify_payment_status_usecase.dart';

abstract class LocationRepository {
  Future<Either<Failure, Position>> getCurrentLocation();
  Future<Either<Failure, DefaultLocationResponse>> getDefaultLocation();
  Future<Either<Failure, TmoSiteNearByLocationResponse>> getNearBySites(
      NearBySitesParams params);
  Future<Either<Failure, InviteSiteContactResponse>> getInviteTmoEmail(
      InviteTmoEmailParams params);
  Future<Either<Failure, SignupResponse>> shareSiteToEmail(
      ShareSiteEmailParams params);
      Future<Either<Failure, EncriptedSiteIdResponse>> getEncriptedSiteId  ( int params);
  Future<Either<Failure, SignupResponse>> smsNotificationShareInvite(
      SmsNotificationShareInviteParam params);
  Future<Either<Failure, InviteTmoSiteQrResponse>> getInviteTmoQr(
      InviteTmoQrParams params);
  Future<Either<Failure, TmoSiteNearByLocationResponse>> searchByPhotoAlbumName(
      SearchByPhotoAlbumNameParams searchKey);
  Future<Either<Failure, String>> getShortestRouteByLocation(
      List<LatLng> waypoints);
  Future<Either<Failure, GeneratePaymentIntentResponse>> generatePaymentIntent(
      GeneratePaymentIntentParams params);
  Future<Either<Failure, GetAvailblePurchaseOptionsResponse>> getAvailablePurchaseOption(
      GetAvailablePurchaseOptionParams params);
  Future<Either<Failure, LanguageOptionsResponse>> getLanguageOptions(
      GetLanguageOptionParams params);
  Future<Either<Failure, TicketInviteResponse>> checkPaymentStatus(
      CheckPaymentStatusParams params);
  Future<Either<Failure, VerifyPaymentResponse>> verifyPaymentStatus(
      VerifyPaymentStatusParams params);
  Stream<Position> getPositionStream();
  Future<Either<Failure, bool>> checkBackgroundServiceRunning();
  Future<bool> isAvailable();
  Future<Either<Failure,List<ProductDetails>>> fetchProducts(Set<String> productIds);
  Future<void> buy(ProductDetails product);
  Future<void> completePurchase(PurchaseDetails purchaseDetail);
  Future<void> restore();
  Stream<List<PurchaseDetails>> get purchaseUpdates;

}
