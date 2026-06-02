import 'dart:async';

import 'package:dartz/dartz.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_maps_flutter_platform_interface/src/types/location.dart';
import 'package:in_app_purchase_platform_interface/src/types/product_details.dart';
import 'package:in_app_purchase_platform_interface/src/types/purchase_details.dart';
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
import 'package:tmo/featuers/explore/domain/use_cases/share_site_enmail_use_case.dart';
import 'package:tmo/featuers/explore/domain/use_cases/sms_notification_share_invite_use_case.dart';
import 'package:tmo/featuers/explore/domain/use_cases/verify_payment_status_usecase.dart';

import '../../../../core/constant/strings.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/network/network_info.dart';
import '../../../signup/data/models/user/signup_response.dart';
import '../../domain/repositories/location_repository.dart';
import '../../domain/use_cases/check_payment_status_usecase.dart';
import '../../domain/use_cases/search_by_photo_album_name_usecase.dart';
import '../data_sources/location_data_source.dart';
import '../data_sources/remote/IapLocalDataSource.dart';
import '../data_sources/remote/explore_remote_data_source.dart';
import '../models/available_purchage_options/GetAvailblePurchaseOptionsResponse.dart';
import '../models/invite_site_contact/Invite_site_contact_response.dart';
import '../models/invite_tmo_qr/invite_tmo_site_qr_reponse.dart';
import '../models/language_option/language_options_response.dart';
import '../models/site_encription/site_encription_response.dart';
import '../models/ticket_invite_response.dart';
import '../models/tmo_site_near_by_location_response.dart';

class LocationRepositoryImpl implements LocationRepository {
  final LocationDataSource locationDataSource;
  final ExploreRemoteDataSource remoteDataSource;
  final NetworkInfo networkInfo;
  final IapLocalDataSource datasource;
  StreamController<List<PurchaseDetails>> _controller = StreamController.broadcast();
  LocationRepositoryImpl(
      {required this.locationDataSource,
      required this.remoteDataSource,
      required this.networkInfo,
      required this.datasource}){
    datasource.purchaseStream.listen((purchases) {
      _controller.add(purchases);
    });
  }

  @override
  Future<Either<Failure, Position>> getCurrentLocation() async {
    try {
      final position = await locationDataSource.getCurrentLocation();
      return Right(position);
    } on CacheFailure {
      return Left(CacheFailure());
    }
  }

  @override
  Future<Either<Failure, TmoSiteNearByLocationResponse>> getNearBySites(
      NearBySitesParams params) async {
    if (await networkInfo.isConnected) {
      final remoteResponse = await remoteDataSource.getNearBySites(params);
      return Right(remoteResponse);
    } else {
      print("No internet available");
      return Left(NetworkFailure(networkErrorMessage));
    }
  }

  @override
  Future<Either<Failure, InviteTmoSiteQrResponse>> getInviteTmoQr(
      InviteTmoQrParams params) async {
    if (await networkInfo.isConnected) {
      final remoteResponse = await remoteDataSource.getInviteTmoQr(params);
      return Right(remoteResponse);
    } else {
      print("No internet available");
      return Left(NetworkFailure(networkErrorMessage));
    }
  }

  @override
  Future<Either<Failure, InviteSiteContactResponse>> getInviteTmoEmail(
      InviteTmoEmailParams params) async {
    if (await networkInfo.isConnected) {
      final remoteResponse = await remoteDataSource.getInviteTmoEmail(params);
      return Right(remoteResponse);
    } else {
      print("No internet available");
      return Left(NetworkFailure(networkErrorMessage));
    }
  }

  @override
  Future<Either<Failure, TmoSiteNearByLocationResponse>> searchByPhotoAlbumName(
      SearchByPhotoAlbumNameParams searchKey) async {
    if (await networkInfo.isConnected) {
      final remoteResponse = await remoteDataSource.getSearchData(searchKey);
      return Right(remoteResponse);
    } else {
      print("No internet available");
      return Left(NetworkFailure(networkErrorMessage));
    }
  }

  @override
  Future<Either<Failure, String>> getShortestRouteByLocation(
      List<LatLng> waypoints) {
    // TODO: implement getShortestRouteByLocation
    throw UnimplementedError();
  }

  @override
  Future<Either<Failure, GeneratePaymentIntentResponse>> generatePaymentIntent(GeneratePaymentIntentParams params) async{
    if (await networkInfo.isConnected) {
      final remoteResponse = await remoteDataSource.generatePaymentIntent(params);
      return Right(remoteResponse);
    } else {
      print("No internet available");
      return Left(NetworkFailure(networkErrorMessage));
    }
  }
  @override
  Future<Either<Failure, TicketInviteResponse>> checkPaymentStatus(
      CheckPaymentStatusParams params) async {
    if (await networkInfo.isConnected) {
      final remoteResponse = await remoteDataSource.checkPaymentStatus(params);
      return Right(remoteResponse);
    } else {
      print("No internet available");
      return Left(NetworkFailure(networkErrorMessage));
    }
  }

  @override
  Future<Either<Failure, GetAvailblePurchaseOptionsResponse>> getAvailablePurchaseOption(GetAvailablePurchaseOptionParams params) async{
    if (await networkInfo.isConnected) {
      final remoteResponse = await remoteDataSource.getAvailablePurchaseOption(params);
      return Right(remoteResponse);
    } else {
      print("No internet available");
      return Left(NetworkFailure(networkErrorMessage));
    }
  }

 @override
Stream<Position> getPositionStream() {
  return locationDataSource.positionStream();
 }


  @override
  Future<Either<Failure, LanguageOptionsResponse>> getLanguageOptions(GetLanguageOptionParams params) async{
    if (await networkInfo.isConnected) {
      final remoteResponse = await remoteDataSource.getLanguageOptions(params);
      return Right(remoteResponse);
    } else {
      print("No internet available");
      return Left(NetworkFailure(networkErrorMessage));
    }
  }

  @override
  Future<Either<Failure, bool>> checkBackgroundServiceRunning() {
    // TODO: implement checkBackgroundServiceRunning
    throw UnimplementedError();
  }

  @override
  Future<Either<Failure,  List<ProductDetails>>> fetchProducts(Set<String> productIds) async {
    final response = await datasource.queryProductDetails(productIds);
    if (response.notFoundIDs.isNotEmpty) {
      // handle missing ids appropriately
      return Left(NetworkFailure(" MissingProducts  ids appropriately"));
    }
    return  Right(response.productDetails);
  }

  @override
  Future<void> buy(ProductDetails product) => datasource.buyProduct(product);

  @override
  Future<void> restore() => datasource.restorePurchases();


  @override
  Future<bool> isAvailable() => datasource.isAvailable();




  @override
  Stream<List<PurchaseDetails>> get purchaseUpdates => _controller.stream;

  @override
  Future<Either<Failure, VerifyPaymentResponse>> verifyPaymentStatus(VerifyPaymentStatusParams params) async{
    if (await networkInfo.isConnected) {
      final remoteResponse = await remoteDataSource.verifyPaymentStatus(params);
      return Right(remoteResponse);
    } else {
      print("No internet available");
      return Left(NetworkFailure(networkErrorMessage));
    }
  }

  @override
  Future<void> completePurchase(PurchaseDetails purchaseDetail) {
    return datasource.completePurchase(purchaseDetail);
  }

  @override
  Future<Either<Failure, SignupResponse>> shareSiteToEmail(ShareSiteEmailParams params) async {
    if (await networkInfo.isConnected) {
      final remoteResponse = await remoteDataSource.shareSiteToEmail(params);
      return Right(remoteResponse);
    } else {
      print("No internet available");
      return Left(NetworkFailure(networkErrorMessage));
    }
}

  @override
  Future<Either<Failure, DefaultLocationResponse>> getDefaultLocation() async{
    if (await networkInfo.isConnected) {
      final remoteResponse = await remoteDataSource.getDefaultLocation();
      return Right(remoteResponse);
    } else {
      print("No internet available");
      return Left(NetworkFailure(networkErrorMessage));
    }
  }

  @override
  Future<Either<Failure, SignupResponse>> smsNotificationShareInvite(SmsNotificationShareInviteParam params) async{
    if (await networkInfo.isConnected) {
      final remoteResponse = await remoteDataSource.smsNotificationShareInviteSite(params);
      return Right(remoteResponse);
    } else {
      print("No internet available");
      return Left(NetworkFailure(networkErrorMessage));
    }
  }

 @override
  Future<Either<Failure, EncriptedSiteIdResponse>> getEncriptedSiteId(int params) async{
    if (await networkInfo.isConnected) {
      final remoteResponse = await remoteDataSource.getEncrpitedSiteId(params);
      return Right(remoteResponse);
    } else {
      print("No internet available");
      return Left(NetworkFailure(networkErrorMessage));
    }
  }
}
