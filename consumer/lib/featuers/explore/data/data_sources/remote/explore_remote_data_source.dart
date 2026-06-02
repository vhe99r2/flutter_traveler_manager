import 'dart:io';

import 'package:dio/dio.dart';
import 'package:tmo/core/constant/strings.dart';
import 'package:tmo/core/network/end_points.dart';
import 'package:tmo/featuers/explore/data/models/defaulte_location/defaulte_location_response.dart';
import 'package:tmo/featuers/explore/data/models/invite_tmo_qr_response.dart';
import 'package:tmo/featuers/explore/data/models/payment_models/Generate_payment_intent_response.dart';
import 'package:tmo/featuers/explore/data/models/tmo_site_near_by_location_response.dart';
import 'package:tmo/featuers/explore/data/models/verifyPayment/verify_payment_response.dart';
import 'package:tmo/featuers/explore/domain/use_cases/generate_payment_intent_use_case.dart';
import 'package:tmo/featuers/explore/domain/use_cases/get_available_purchase_option_use_case.dart';
import 'package:tmo/featuers/explore/domain/use_cases/get_invite_enmail_use_case.dart';
import 'package:tmo/featuers/explore/domain/use_cases/get_invite_qr_use_case.dart';
import 'package:tmo/featuers/explore/domain/use_cases/get_near_by_sites_use_case.dart';
import 'package:tmo/featuers/explore/domain/use_cases/sms_notification_share_invite_use_case.dart';
import '../../../../../core/error/exceptions.dart';
import '../../../../../core/error/failures.dart';
import '../../../../signup/data/models/user/signup_response.dart';
import '../../../domain/use_cases/check_payment_status_usecase.dart';
import '../../../domain/use_cases/get_language_option_use_case.dart';
import '../../../domain/use_cases/get_regional_site_usecase.dart';
import '../../../domain/use_cases/search_by_photo_album_name_usecase.dart';
import '../../../domain/use_cases/share_site_enmail_use_case.dart';
import '../../../domain/use_cases/verify_payment_status_usecase.dart';
import '../../models/available_purchage_options/GetAvailblePurchaseOptionsResponse.dart';
import '../../models/invite_site_contact/Invite_site_contact_response.dart';
import '../../models/invite_tmo_qr/invite_tmo_site_qr_reponse.dart';
import '../../models/language_option/language_options_response.dart';
import '../../models/site_encription/site_encription_response.dart';
import '../../models/ticket_invite_response.dart';

abstract class ExploreRemoteDataSource {
  Future<TmoSiteNearByLocationResponse> getNearBySites(NearBySitesParams params);
  Future<InviteTmoSiteQrResponse> getInviteTmoQr(InviteTmoQrParams params);
  Future<InviteSiteContactResponse> getInviteTmoEmail(InviteTmoEmailParams params);
  Future<SignupResponse> shareSiteToEmail(ShareSiteEmailParams params);
  Future<EncriptedSiteIdResponse> getEncrpitedSiteId(int params);
  Future<SignupResponse> smsNotificationShareInviteSite(SmsNotificationShareInviteParam params);
  Future<TmoSiteNearByLocationResponse> getSearchData(SearchByPhotoAlbumNameParams searchKey);
  Future<GeneratePaymentIntentResponse> generatePaymentIntent(GeneratePaymentIntentParams params);
  Future<GetAvailblePurchaseOptionsResponse> getAvailablePurchaseOption(GetAvailablePurchaseOptionParams params);
  Future<TicketInviteResponse> checkPaymentStatus(CheckPaymentStatusParams params);
  Future<VerifyPaymentResponse> verifyPaymentStatus(VerifyPaymentStatusParams params);
  Future<TmoSiteNearByLocationResponse> getRegionalSites(RegionalSitesParams params);
  Future<LanguageOptionsResponse> getLanguageOptions(GetLanguageOptionParams params);
  Future<DefaultLocationResponse> getDefaultLocation();
}

class ExploreRemoteDataSourceImpl implements ExploreRemoteDataSource {
  final Dio client;
  ExploreRemoteDataSourceImpl({required this.client});

  @override
  Future<TmoSiteNearByLocationResponse> getNearBySites(NearBySitesParams params) async {
    client.options.headers[NeedAuth] = true;
    final response = await client.post(
      '/common/nearby-locations',
      queryParameters: params.toQueryJson(),
      data: params.toBodyJson(),
    );
    if (response.statusCode == 200 || response.statusCode == 201) {
      return TmoSiteNearByLocationResponse.fromJson(response.data);
    } else if (response.statusCode == 400 || response.statusCode == 401) {
      throw CredentialFailure(unKnowErrorMessage);
    } else {
      throw ServerFailure("Something went wrong");
    }
  }

  @override
  Future<TmoSiteNearByLocationResponse> getRegionalSites(
      RegionalSitesParams params) async {
    client.options.headers[NeedAuth] = true;
    final response =
    await client.post('/common/regional-sites?is_notification=${params.isNotification}', data: params.toJson());
    if (response.statusCode == 200 || response.statusCode == 201) {
      print("data ------> ${response.data}");
      return TmoSiteNearByLocationResponse.fromJson(response.data);
    } else if (response.statusCode == 400 || response.statusCode == 401) {
      throw CredentialFailure(unKnowErrorMessage);
    } else {
      throw ServerFailure("Something went wrong");
    }
  }

  @override
  Future<TmoSiteNearByLocationResponse> getSearchData(SearchByPhotoAlbumNameParams searchKey) async {
    final response = await client.get('/user/tmo-sites', queryParameters: searchKey.toJson());
    if (response.statusCode == 200 || response.statusCode == 201) {
      return TmoSiteNearByLocationResponse.fromJson(response.data);
    } else if (response.statusCode == 400 || response.statusCode == 401) {
      throw CredentialFailure(unKnowErrorMessage);
    } else {
      throw ServerFailure("Something went wrong");
    }
  }

  @override
  Future<InviteTmoSiteQrResponse> getInviteTmoQr(InviteTmoQrParams params) async {
    client.options.headers[NeedAuth] = true;
    final response = await client.get('/user/organizations/${params.tmoSiteId}/tickets/${params.ticketId}');
    if (response.statusCode == 200 || response.statusCode == 201) {
      return InviteTmoSiteQrResponse.fromJson(response.data);
    } else if (response.statusCode == 400 || response.statusCode == 401) {
      throw CredentialFailure(unKnowErrorMessage);
    } else {
      throw ServerFailure("Something went wrong");
    }
  }

  @override
  Future<InviteSiteContactResponse> getInviteTmoEmail(InviteTmoEmailParams params) async {
    client.options.headers[NeedAuth] = true;
    final response = await client.post('/user/organizations/${params.tmoSiteId}/tickets/${params.ticketId}/send-invitation', data: params.toJson());
    if (response.statusCode == 200 || response.statusCode == 201) {
      return InviteSiteContactResponse.fromJson(response.data);
    } else if (response.statusCode == 400 || response.statusCode == 401) {
      throw CredentialFailure(unKnowErrorMessage);
    } else {
      throw ServerFailure("Something went wrong");
    }
  }

  @override
  Future<GeneratePaymentIntentResponse> generatePaymentIntent(GeneratePaymentIntentParams params) async{
    client.options.headers[NeedAuth] = true;
    final response = await client.post(EndPoints.generatePaymentIntent(siteId: params.tmoSiteId), data: params.toJson());
    if (response.statusCode == 200 || response.statusCode == 201) {
      return GeneratePaymentIntentResponse.fromJson(response.data);
    } else if (response.statusCode == 400 || response.statusCode == 401) {
      throw CredentialFailure(unKnowErrorMessage);
    } else {
      throw ServerFailure("Something went wrong");
    }
  }
  @override
  Future<TicketInviteResponse> checkPaymentStatus(
      CheckPaymentStatusParams params) async {
    client.options.headers[NeedAuth] = true;
    final response = await client.get(EndPoints.checkPaymentStatus(siteId: params.siteId), data: params.toJson());
    // final response = await client.get('/v5/user/organizations/${params.siteId}/history');
    if (response.statusCode == 200 || response.statusCode == 201) {
      return TicketInviteResponse.fromJson(response.data);
    } else if (response.statusCode == 400 || response.statusCode == 401) {
      throw CredentialFailure(unKnowErrorMessage);
    } else {
      throw ServerFailure("Something went wrong");
    }
  }

  @override
  Future<GetAvailblePurchaseOptionsResponse> getAvailablePurchaseOption(GetAvailablePurchaseOptionParams params) async{
    client.options.headers[NeedAuth] = true;
    final response = await client.get(EndPoints.getAvailablePurchaseOptions(siteId: params.tmoSiteId,adult:params.adults ,children:params.childrens));
    if (response.statusCode == 200 || response.statusCode == 201) {
      return GetAvailblePurchaseOptionsResponse.fromJson(response.data);
    } else if (response.statusCode == 400 || response.statusCode == 401) {
      throw CredentialFailure(unKnowErrorMessage);
    } else {
      throw ServerFailure("Something went wrong");
    }
  }

  @override
  Future<LanguageOptionsResponse> getLanguageOptions(GetLanguageOptionParams params) async{
    client.options.headers[NeedAuth] = true;
    final response = await client.get(EndPoints.getAvailableSiteOptions(siteId: params.tmoSiteId),queryParameters: params.toJson());
    if (response.statusCode == 200 || response.statusCode == 201) {
      return LanguageOptionsResponse.fromJson(response.data);
    } else if (response.statusCode == 400 || response.statusCode == 401) {
      throw CredentialFailure(unKnowErrorMessage);
    } else {
      throw ServerFailure("Something went wrong");
    }
  }

  @override
  Future<VerifyPaymentResponse> verifyPaymentStatus(VerifyPaymentStatusParams params) async{
    client.options.headers[NeedAuth] = true;
    String endPoint="";
    // if(Platform.isAndroid){
    //   endPoint=EndPoints.verifyReceiptAndroid;
    // }else{
    //   endPoint=EndPoints.verifyReceipt;
    // }
    final response = await client.post(EndPoints.verifyReceipt, data: params.toJson());
    if (response.statusCode == 200 || response.statusCode == 201) {
      return VerifyPaymentResponse.fromJson(response.data);
    } else if (response.statusCode == 400 || response.statusCode == 401) {
      throw CredentialFailure(unKnowErrorMessage);
    } else {
      throw ServerFailure("Something went wrong");
    }
  }

  @override
  Future<SignupResponse> shareSiteToEmail(ShareSiteEmailParams params) async{
    client.options.headers[NeedAuth] = true;
    final response = await client.post('/user/organizations/${params.tmoSiteId}/share', data: params.toJson());
    if (response.statusCode == 200 || response.statusCode == 201) {
      return SignupResponse.fromJson(response.data);
    } else if (response.statusCode == 400 || response.statusCode == 401) {
      throw CredentialFailure(unKnowErrorMessage);
    } else {
      throw ServerFailure("Something went wrong");
    }
  }

  @override
  Future<DefaultLocationResponse> getDefaultLocation() async{
    client.options.headers[NeedAuth] = false;
    final response = await client.get(EndPoints.defaultLocation);
    if (response.statusCode == 200 || response.statusCode == 201) {
      return DefaultLocationResponse.fromJson(response.data);
    } else if (response.statusCode == 400 || response.statusCode == 401) {
      throw ExceptionFailure(unKnowErrorMessage);
    } else {
      throw ExceptionFailure(unKnowErrorMessage);
    }
  }

  @override
  Future<SignupResponse> smsNotificationShareInviteSite(SmsNotificationShareInviteParam params) async{
    client.options.headers[NeedAuth] = true;
    final response = await client.post(EndPoints.smsNotification, data: params.toJson());
    if (response.statusCode == 200 || response.statusCode == 201) {
      return SignupResponse.fromJson(response.data);
    } else if (response.statusCode == 400 || response.statusCode == 401) {
      throw CredentialFailure(unKnowErrorMessage);
    } else {
      throw ServerFailure("Something went wrong");
    }
  }


  @override
  Future<EncriptedSiteIdResponse> getEncrpitedSiteId(int params) async {
    client.options.headers[NeedAuth] = true;
    final response = await client.get(EndPoints.getEncriptedSite, queryParameters: {"site_id":params});
    if (response.statusCode == 200 || response.statusCode == 201) {
      return EncriptedSiteIdResponse.fromJson(response.data);
    } else if (response.statusCode == 400 || response.statusCode == 401) {
      throw CredentialFailure(unKnowErrorMessage);
    } else {
      throw ServerFailure("Something went wrong");
    }
  }
}
