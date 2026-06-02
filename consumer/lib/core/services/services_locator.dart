import 'dart:io';
import 'package:flutter/foundation.dart';

import 'package:dio/dio.dart';
import 'package:go_router/go_router.dart';
import 'package:path_provider/path_provider.dart';
import 'package:tmo/core/constant/strings.dart';
import 'package:tmo/core/services/media/media_service.dart';
import 'package:tmo/core/services/notification_click_service.dart';
import 'package:tmo/core/services/permission/permission_handler_permission_service.dart';
import 'package:tmo/core/services/permission/permission_service.dart';
import 'package:tmo/featuers/add_traveler_connection/data/data_sources/remote/add_connection_remote_data_source.dart.dart';
import 'package:tmo/featuers/add_traveler_connection/domain/repositories/add_traveler_connection_repository.dart';
import 'package:tmo/featuers/add_traveler_connection/domain/use_cases/add_traveler_connection_usecase.dart';
import 'package:tmo/featuers/add_traveler_connection/presentation/bloc/add_traveler_connection_bloc.dart';
import 'package:tmo/featuers/car_animation/presentation/bloc/car_animation_bloc.dart';
import 'package:tmo/featuers/confirmOtp/data/data_sources/remote/confirm_otp_remote_data_source.dart';
import 'package:tmo/featuers/confirmOtp/data/repositories/confirm_otp_repository_impl.dart';
import 'package:tmo/featuers/confirmOtp/domain/repositories/confirm_otp_repository.dart';
import 'package:tmo/featuers/confirmOtp/domain/use_cases/confirm_otp_usecase.dart';
import 'package:tmo/featuers/confirmOtp/domain/use_cases/resend_otp_usecase.dart';
import 'package:tmo/featuers/confirmOtp/presentation/bloc/confirm_otp_bloc.dart';
import 'package:tmo/featuers/explore/data/data_sources/location_data_source.dart';
import 'package:tmo/featuers/explore/data/data_sources/remote/explore_remote_data_source.dart';
import 'package:tmo/featuers/explore/data/repositories/location_repository_impl.dart';
import 'package:tmo/featuers/explore/data/repositories/regional_notification_repository_impl.dart';
import 'package:tmo/featuers/explore/domain/repositories/location_repository.dart';
import 'package:tmo/featuers/explore/domain/use_cases/buy_products.dart';
import 'package:tmo/featuers/explore/domain/use_cases/check_background_servic_running_use_case.dart';
import 'package:tmo/featuers/explore/domain/use_cases/check_in_app_purchase_availabe.dart';
import 'package:tmo/featuers/explore/domain/use_cases/check_payment_status_usecase.dart';
import 'package:tmo/featuers/explore/domain/use_cases/generate_payment_intent_use_case.dart';
import 'package:tmo/featuers/explore/domain/use_cases/get_Site_preview_encripted_id_usecase.dart';
import 'package:tmo/featuers/explore/domain/use_cases/get_complete_purchase.dart';
import 'package:tmo/featuers/explore/domain/use_cases/get_current_location_use_case.dart';
import 'package:tmo/featuers/explore/domain/use_cases/get_default_location_use_case.dart';
import 'package:tmo/featuers/explore/domain/use_cases/get_encripted_site_id_use_case.dart';
import 'package:tmo/featuers/explore/domain/use_cases/get_invite_qr_use_case.dart';
import 'package:tmo/featuers/explore/domain/use_cases/get_language_option_use_case.dart';
import 'package:tmo/featuers/explore/domain/use_cases/get_near_by_sites_use_case.dart';
import 'package:tmo/featuers/explore/domain/use_cases/get_regional_site_usecase.dart';
import 'package:tmo/featuers/explore/domain/use_cases/share_site_enmail_use_case.dart';
import 'package:tmo/featuers/explore/domain/use_cases/sms_notification_share_invite_use_case.dart';
import 'package:tmo/featuers/explore/presentation/bloc/explore_bloc.dart';
import 'package:tmo/featuers/forgotPassword/data/data_sources/remote/forget_password_remote_data_source.dart';
import 'package:tmo/featuers/forgotPassword/data/repositories/forget_password_repository_impl.dart';
import 'package:tmo/featuers/forgotPassword/domain/repositories/forget_password_repository.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:get_it/get_it.dart';
import 'package:internet_connection_checker/internet_connection_checker.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:tmo/featuers/home_Invitations/data/repositories/repositories.dart';
import 'package:tmo/featuers/home_Invitations/data/sources/sources.dart';
import 'package:tmo/featuers/home_Invitations/domain/repositories/repositories.dart';
import 'package:tmo/featuers/home_Invitations/domain/usecases/accept_reject_usercases.dart';
import 'package:tmo/featuers/home_Invitations/domain/usecases/get_travelers_usecases.dart';
import 'package:tmo/featuers/home_Invitations/presentation/bloc/home_invitations_bloc.dart';
import 'package:tmo/featuers/home_my_travels/data/repositories/repositories.dart';
import 'package:tmo/featuers/home_my_travels/data/sources/sources.dart';
import 'package:tmo/featuers/home_my_travels/domain/repositories/repositories.dart';
import 'package:tmo/featuers/home_my_travels/domain/usecases/action_home_my_travels_usercases.dart';
import 'package:tmo/featuers/home_my_travels/domain/usecases/get_home_my_travels_usecases.dart';
import 'package:tmo/featuers/home_my_travels/presentation/bloc/home_my_travels_bloc.dart';
import 'package:tmo/featuers/me_profile/data/data_sources/remote/me_profile_remote_data_source.dart.dart';
import 'package:tmo/featuers/me_profile/domain/use_cases/get_profile_data_usecase.dart';
import 'package:tmo/featuers/notification_list/data/remote/notification_list_remote_data_source.dart.dart';
import 'package:tmo/featuers/notification_list/presentation/bloc/notification_list_bloc.dart';
import 'package:tmo/featuers/organization/presentation/bloc/organization_bloc.dart';
import 'package:tmo/featuers/organizationView/organization_detail/data/repositories/repositories.dart';
import 'package:tmo/featuers/organizationView/organization_detail/data/sources/sources.dart';
import 'package:tmo/featuers/organizationView/organization_detail/domain/repositories/repositories.dart';
import 'package:tmo/featuers/organizationView/organization_detail/domain/usecases/follow_organization_detail_usercases.dart';
import 'package:tmo/featuers/organizationView/organization_detail/domain/usecases/get_organization_detail_usecases.dart';
import 'package:tmo/featuers/organizationView/organization_detail/presentation/bloc/organization_detail_bloc.dart';
import 'package:tmo/featuers/organizationView/organizations_add_item/data/repositories/repositories.dart';
import 'package:tmo/featuers/organizationView/organizations_add_item/data/sources/sources.dart';
import 'package:tmo/featuers/organizationView/organizations_add_item/domain/repositories/repositories.dart';
import 'package:tmo/featuers/organizationView/organizations_add_item/domain/usecases/delete_organizations_Item_usercases.dart';
import 'package:tmo/featuers/organizationView/organizations_add_item/domain/usecases/get_connected_organizations_Item_usecases.dart';
import 'package:tmo/featuers/organizationView/organizations_add_item/presentation/bloc/organizations_add_Item_bloc.dart';
import 'package:tmo/featuers/organizationView/organizations_item/data/repositories/repositories.dart';
import 'package:tmo/featuers/organizationView/organizations_item/data/sources/sources.dart';
import 'package:tmo/featuers/organizationView/organizations_item/domain/repositories/repositories.dart';
import 'package:tmo/featuers/organizationView/organizations_item/domain/usecases/delete_organizations_Item_usercases.dart';
import 'package:tmo/featuers/organizationView/organizations_item/domain/usecases/get_connected_organizations_Item_usecases.dart';
import 'package:tmo/featuers/organizationView/organizations_item/presentation/bloc/organizations_Item_bloc.dart';
import 'package:tmo/featuers/personal_setting/domian/use_case/personal_setting_update_usecase.dart';
import 'package:tmo/featuers/profile/domian/use_case/consumer_profile_update_usecase.dart';
import 'package:tmo/featuers/profile/domian/use_case/delete_account_usecase.dart';
import 'package:tmo/featuers/profile/domian/use_case/signout_usecase.dart';
import 'package:tmo/featuers/purachase_history/domain/use_case/get_purchase_history_usecase.dart';
import 'package:tmo/featuers/purachase_history/presentation/bloc/purchase_history_bloc.dart';
import 'package:tmo/featuers/qr_code_scanner/data/repositories/repositories.dart';
import 'package:tmo/featuers/qr_code_scanner/data/sources/sources.dart';
import 'package:tmo/featuers/qr_code_scanner/domain/repositories/repositories.dart';
import 'package:tmo/featuers/qr_code_scanner/domain/usecases/get_qr_code_scanner_site_photo_detail_usecases.dart';
import 'package:tmo/featuers/qr_code_scanner/domain/usecases/get_qr_code_scanner_usecases.dart';
import 'package:tmo/featuers/qr_code_scanner/domain/usecases/remove_qr_code_scanner_usercases.dart';
import 'package:tmo/featuers/qr_code_scanner/domain/usecases/update_qr_code_scanner_usecases.dart';
import 'package:tmo/featuers/qr_code_scanner/presentation/bloc/qr_code_scanner_bloc.dart';
import 'package:tmo/featuers/resetPassword/data/data_sources/remote/reset_password_remote_data_source.dart';
import 'package:tmo/featuers/resetPassword/domain/repositories/reset_password_repository.dart';
import 'package:tmo/featuers/resetPassword/domain/use_cases/Reset_password_usecase.dart';
import 'package:tmo/featuers/resetPassword/presentation/bloc/reset_password_bloc.dart';
import 'package:tmo/featuers/personal_setting/data/data_sources/remote/personal_setting_remote_data_source.dart.dart';
import 'package:tmo/featuers/personal_setting/data/repositories/personal_setting_repository_impl.dart';
import 'package:tmo/featuers/personal_setting/domian/repositories/personal_setting_repository.dart';
import 'package:tmo/featuers/personal_setting/presentation/bloc/personal_setting_bloc.dart';
import 'package:tmo/featuers/save_photo_immersive_content/presentation/bloc/save_photo_immersive_content_bloc.dart';
import 'package:tmo/featuers/saved_item/data/data_sources/save_photo_remote_data_source.dart';
import 'package:tmo/featuers/saved_item/data/repositories/save_photo_repo_impl.dart';
import 'package:tmo/featuers/saved_item/domain/repositories/save_photo_repository.dart';
import 'package:tmo/featuers/saved_item/domain/use_cases/get_save_photo_usecase.dart';
import 'package:tmo/featuers/saved_item/presentation/bloc/save_photo_bloc.dart';
import 'package:tmo/featuers/signin/data/data_sources/remote/signin_remote_data_source.dart';
import 'package:tmo/featuers/signin/domain/repositories/signin_repository.dart';
import 'package:tmo/featuers/signin/presentation/bloc/signin_bloc.dart';
import 'package:tmo/featuers/signup/data/data_sources/local/signup_local_data_source.dart';
import 'package:tmo/featuers/signup/data/data_sources/remote/signup_remote_data_source.dart';
import 'package:tmo/featuers/signup/data/repositories/signup_repository_impl.dart';
import 'package:tmo/featuers/signup/domain/use_cases/get_site_preference_use_case.dart';
import 'package:tmo/featuers/siteMapPreview/domain/usecase/get_Site_preview_by_id_usecase.dart';
import 'package:tmo/featuers/siteMapPreview/presentation/bloc/site_map_preview_bloc.dart';
import 'package:tmo/featuers/sitePreview/domain/use_cases/add_to_favourite_usecase.dart';
import 'package:tmo/featuers/sitePreview/domain/use_cases/add_to_save_photo_usecase.dart';
import 'package:tmo/featuers/sitePreview/domain/use_cases/add_to_visited_site_usecase.dart';
import 'package:tmo/featuers/sitePreview/domain/use_cases/remove_from_favourite_usecase.dart';
import 'package:tmo/featuers/sitePreview/domain/use_cases/submit_report_content_usecase.dart';
import 'package:tmo/featuers/siteVisited/data/data_sources/visited_remote_data_source.dart';
import 'package:tmo/featuers/siteVisited/data/repositories/visited_sites_repo_impl.dart';
import 'package:tmo/featuers/siteVisited/domain/repositories/visited_repository.dart';
import 'package:tmo/featuers/siteVisited/domain/use_cases/get_visited_usecase.dart';
import 'package:tmo/featuers/siteVisited/presentation/bloc/visited_bloc.dart';
import 'package:tmo/featuers/travelers_item/data/repositories/repositories.dart';
import 'package:tmo/featuers/travelers_item/data/sources/sources.dart';
import 'package:tmo/featuers/travelers_item/domain/repositories/repositories.dart';
import 'package:tmo/featuers/travelers_item/domain/usecases/remove_connection_attachment_usercases.dart';
import 'package:tmo/featuers/travelers_item/domain/usecases/get_connected_travelers_usecases.dart';
import 'package:tmo/featuers/travelers_item/domain/usecases/update_travelers_usecases.dart';
import 'package:tmo/featuers/travelers_item/presentation/bloc/travelers_item_bloc.dart';
import 'package:tmo/featuers/verifyOtp/data/data_sources/local/verify_otp_local_data_source.dart';
import 'package:tmo/featuers/verifyOtp/data/data_sources/remote/verify_otp_remote_data_source.dart';
import 'package:tmo/featuers/verifyOtp/data/repositories/verify_otp_repository_impl.dart';
import 'package:tmo/featuers/verifyOtp/domain/repositories/verify_otp_repository.dart';
import 'package:tmo/featuers/verifyOtp/domain/use_cases/verify_otp_usecase.dart';
import 'package:tmo/featuers/verifyOtp/presentation/bloc/verify_otp_bloc.dart';
import '../../config/router/app_router.dart';
import '../../featuers/add_traveler_connection/data/repositories/Add_traveler_connection_repository_impl.dart';
import '../../featuers/dashboard/data/data_sources/local/user_local_data_source.dart';
import '../../featuers/dashboard/data/repositories/dashboard_repository_impl.dart';
import '../../featuers/dashboard/domain/repositories/dashboard_repository.dart';
import '../../featuers/dashboard/domain/use_cases/get_cached_clear_usecase.dart';
import '../../featuers/dashboard/domain/use_cases/get_cached_user_usecase.dart';
import '../../featuers/dashboard/presentation/bloc/bottom_navigation_bloc.dart';
import '../../featuers/direction/data/data_sources/remote/direction_remote_data_source.dart';
import '../../featuers/direction/data/repositories/direction_repository_impl.dart';
import '../../featuers/direction/domain/repositories/direction_repository.dart';
import '../../featuers/direction/domain/use_cases/get_shortes_path_use_case.dart';
import '../../featuers/direction/domain/use_cases/get_steps_use_case.dart';
import '../../featuers/direction/presentation/bloc/direction_screen_bloc.dart';
import '../../featuers/email_verification/data/data_sources/remote/email_verify_remote_data_source.dart';
import '../../featuers/email_verification/data/repositories/email_verify_repository_impl.dart';
import '../../featuers/email_verification/domain/repositories/email_verify_repository.dart';
import '../../featuers/email_verification/domain/use_cases/email_verify_use_case.dart';
import '../../featuers/email_verification/domain/use_cases/resend_email_verify_use_case.dart';
import '../../featuers/email_verification/presentation/bloc/email_verification_bloc.dart';
import '../../featuers/explore/data/data_sources/remote/IapLocalDataSource.dart';
import '../../featuers/explore/domain/repositories/regional_notification_repository.dart';
import '../../featuers/explore/domain/use_cases/get_available_purchase_option_use_case.dart';
import '../../featuers/explore/domain/use_cases/get_change_location_use_case.dart';
import '../../featuers/explore/domain/use_cases/get_in_app_purchase_products.dart';
import '../../featuers/explore/domain/use_cases/get_invite_enmail_use_case.dart';
import '../../featuers/explore/domain/use_cases/listen_purchase_updates.dart';
import '../../featuers/explore/domain/use_cases/search_by_photo_album_name_usecase.dart';
import '../../featuers/explore/domain/use_cases/verify_payment_status_usecase.dart';
import '../../featuers/explore/presentation/bloc/bottom_sheet/traveller_dialog_bloc.dart';
import '../../featuers/favorites/data/data_sources/favourites_remote_data_source.dart';
import '../../featuers/favorites/data/repositories/tmo_favourites_sites_repo_impl.dart';
import '../../featuers/favorites/domain/repositories/favourites_repository.dart';
import '../../featuers/favorites/domain/use_cases/get_favourites_usecase.dart';
import '../../featuers/favorites/presentation/bloc/favourites_bloc.dart';
import '../../featuers/forgotPassword/domain/use_cases/forget_password_usecase.dart';
import '../../featuers/forgotPassword/presentation/bloc/forget_password_bloc.dart';
import '../../featuers/indoor_immersive_content/presentation/bloc/indoor_immersive_bloc.dart';
import '../../featuers/localization/data/loaders/remote_asset_loader.dart';
import '../../featuers/localization/data/local/local_locale_ds.dart';
import '../../featuers/localization/data/remote/remote_locale_ds.dart';
import '../../featuers/localization/data/repositories/locale_repository_impl.dart';
import '../../featuers/localization/domain/repositories/locale_repository.dart';
import '../../featuers/localization/domain/use_case/load_local_translations.dart';
import '../../featuers/localization/domain/use_case/sync_remote_translations.dart';
import '../../featuers/localization/presentation/bloc/locale_bloc.dart';
import '../../featuers/me_profile/data/data_sources/local/me_profile_local_data_source.dart';
import '../../featuers/me_profile/data/repositories/me_profile_repository_impl.dart';
import '../../featuers/me_profile/domain/repositories/me_profile_repository.dart';
import '../../featuers/me_profile/domain/use_cases/get_cached_oragnization_detail_usecase.dart';
import '../../featuers/me_profile/presentation/bloc/me_profile_bloc.dart';
import '../../featuers/notification/data/repository/notification_repository_impl.dart';
import '../../featuers/notification/domain/repository/notification_repository.dart';
import '../../featuers/notification/domain/usecase/get_fcm_token_usecase.dart';
import '../../featuers/notification/domain/usecase/initialize_notifications_usecase.dart';
import '../../featuers/notification/presentation/bloc/notification_bloc.dart';
import '../../featuers/notification_list/data/repository/notification_list_repository_impl.dart';
import '../../featuers/notification_list/domain/repository/notification_list_repository.dart';
import '../../featuers/notification_list/domain/usecase/get_notification_list_usecase.dart';
import '../../featuers/outdoorSitePreview/presentation/bloc/outdoor_site_preview_bloc.dart';
import '../../featuers/outdoor_immersive_content/presentation/bloc/outdoor_immersive_content_bloc.dart';
import '../../featuers/profile/data/data_sources/local/profile_local_data_source.dart';
import '../../featuers/profile/data/data_sources/remote/profile_remote_data_source.dart.dart';
import '../../featuers/profile/data/repositories/profile_repository_impl.dart';
import '../../featuers/profile/domian/repositories/profile_repository.dart';
import '../../featuers/profile/domian/use_case/change_password_usecase.dart';
import '../../featuers/profile/domian/use_case/delete_profile_summary_usecase.dart';
import '../../featuers/profile/domian/use_case/get_profile_summary_usecase.dart';
import '../../featuers/profile/domian/use_case/update_profile_summary_usecase.dart';
import '../../featuers/profile/presentation/bloc/profile_bloc.dart';
import '../../featuers/purachase_history/data/data_sources/remote/purchase_history_remote_data_source.dart';
import '../../featuers/purachase_history/data/repositories/purchase_history_repository_impl.dart';
import '../../featuers/purachase_history/domain/repositories/purchase_history_repository.dart';
import '../../featuers/resetPassword/data/repositories/reset_password_repository_impl.dart';
import '../../featuers/signin/data/data_sources/local/signin_local_data_source.dart';
import '../../featuers/signin/data/repositories/signin_repository_impl.dart';
import '../../featuers/signin/domain/use_cases/get_cached_user_usecase.dart';
import '../../featuers/signin/domain/use_cases/sign_in_usecase.dart';
import '../../featuers/signup/domain/repositories/signup_repository.dart';
import '../../featuers/signup/domain/use_cases/consumer_sign_up_usecase.dart';

import '../../featuers/signup/domain/use_cases/language_usecase.dart';
import '../../featuers/signup/presentation/bloc/signup_bloc.dart';
import '../../featuers/siteMapPreview/data/data_sources/remote/site_preview_deep_linking_remote_data_source.dart';
import '../../featuers/siteMapPreview/data/repository/site_preview_repository_impl.dart';
import '../../featuers/siteMapPreview/domain/repository/site_preview_repository.dart';
import '../../featuers/sitePreview/data/data_sources/local/user_local_data_source.dart';
import '../../featuers/sitePreview/data/data_sources/remote/site_preview_remote_data_source.dart';
import '../../featuers/sitePreview/data/repositories/site_preview_repository_impl.dart';
import '../../featuers/sitePreview/domain/repositories/site_preview_repository.dart';
import '../../featuers/sitePreview/domain/use_cases/get_cached_user_usecase.dart';
import '../../featuers/sitePreview/domain/use_cases/site_preview_usecase.dart';
import '../../featuers/sitePreview/domain/use_cases/submit_rating_usecase.dart';
import '../../featuers/sitePreview/presentation/bloc/site_preview_bloc.dart';
import '../../featuers/traveler_user_detail/data/data/remote/traveler_remote_data_source.dart';
import '../../featuers/traveler_user_detail/data/repository/repositories.dart';
import '../../featuers/traveler_user_detail/domain/repository/repositories.dart';
import '../../featuers/traveler_user_detail/domain/use_cases/get_traveler_detail_usecases.dart';
import '../../featuers/traveler_user_detail/presentation/bloc/traveler_user_detail_bloc.dart';
import '../../featuers/verifyOtp/domain/use_cases/resend_otp_usecase.dart';
import '../network/api_call_logging.dart';
import '../network/network_info.dart';
import '../theme/bloc/theme_bloc.dart';
import 'deep_link_service.dart';
import 'media/media_service_interface.dart';
import 'notification_service.dart';

final sl = GetIt.instance;

Future<void> init() async {
  final dir = await getApplicationSupportDirectory();
  sl.registerSingleton<PermissionService>(PermissionHandlerPermissionService());
  sl.registerSingleton<MediaServiceInterface>(MediaService());
  //sl.registerLazySingleton<Dio>(() => Dio());


  sl.registerSingleton<Directory>(dir);
  // Localization
  sl.registerLazySingleton(
        () => RemoteLocaleDataSource(sl()),
  );

  sl.registerLazySingleton(
        () => LocalLocaleDataSource(sl()),
  );

  sl.registerLazySingleton<LocaleRepository>(
        () => LocaleRepositoryImpl(sl(), sl()),
  );

  sl.registerLazySingleton(
        () => LoadLocalTranslations(sl()),
  );

  sl.registerLazySingleton(
        () => SyncRemoteTranslations(sl()),
  );

  sl.registerLazySingleton(
    () => LocaleBloc(sl(), sl<SharedPreferences>()),
  );

  sl.registerLazySingleton(
        () => RemoteAssetLoader(sl()),
  );


  sl.registerLazySingleton<Dio>(() {
    final dio = Dio();
    dio.options.baseUrl = baseUrl;
    dio.interceptors.add(ApiLogging(secureStorage: sl(), goRouter: sl()));
    return dio;
  });

  sl.registerSingleton<GoRouter>(AppRouter.router);
  sl.registerLazySingleton<NotificationClickService>(() => NotificationClickService());





  // BLoC
  sl.registerFactory(() => NotificationBloc(
    initializeNotifications: sl(),
    getToken: sl(),
    // subscribeToTopic: sl(),
  ));

  // Use cases
  sl.registerLazySingleton(() => InitializeNotifications(sl()));
  sl.registerLazySingleton(() => GetToken(sl()));
  // sl.registerLazySingleton(() => SubscribeToTopic(sl()));

  // Repository
  sl.registerLazySingleton<NotificationRepository>(
          () => NotificationRepositoryImpl(sl()));

  // Services
  sl.registerLazySingleton(() => NotificationService(
    onNotificationTap: (route, data) {
      // This will be replaced when initialized
      print('Default handler, should be replaced: $route, $data');
    },
  ));



  //Features Immersive content
  sl.registerFactory(
    () => IndoorImmersiveBloc(),
  );


  //Features - Outdoor Immersive Content
  //Bloc
  sl.registerFactory(() => OutdoorImmersiveContentBloc());

  //Features Save Immersive content
  sl.registerFactory(
        () => SavePhotoImmersiveContentBloc(),
  );

  //Feature -Outdoor Site Preview
  //Bloc
  sl.registerFactory(
    () => OutdoorSitePreviewBloc(sl(), sl(), sl(), sl(), sl(), sl(), sl(),sl(),sl()),
  );

  //Features -dashboard
  //Bloc
  sl.registerLazySingleton(
    () => BottomNavigationBloc(sl(), sl(),sl(),sl(),sl()),
  );
// Use cases
  sl.registerLazySingleton(() => DashboardGetCachedUserUseCase(sl()));
  sl.registerLazySingleton(() => ClearCachedUserUseCase(sl()));
  sl.registerLazySingleton(() => CheckPaymentStatusUseCase(sl()));

  // Repository
  sl.registerLazySingleton<DashboardRepository>(
    () => DashboardRepositoryImpl(
      localDataSource: sl(),
    ),
  );

  // Data sources
  sl.registerLazySingleton<DashboardLocalDataSource>(
    () => DashboardLocalDataSourceImpl(
        sharedPreferences: sl(), secureStorage: sl()),
  );
  //Features - Explore
  // Bloc

  sl.registerFactory(
    () => ExploreBloc(sl(), sl(), sl(), sl(), sl(),sl(),sl(), sl<BottomNavigationBloc>(),sl(),sl(),sl()),
  );
  sl.registerFactory(
        () => TravellerDialogBloc(sl(), sl(), sl(),sl(),sl(), sl(),sl(),sl(),sl(),sl(),sl(),sl(),sl(),sl()),
  );
// Use cases
  sl.registerLazySingleton(() => CheckInAppPurchaseAvailabe(sl()));
  sl.registerLazySingleton(() => SmsNotificationShareInviteUseCase(sl()));
  sl.registerLazySingleton(() => GetDefaultLocationUseCase(sl()));
  sl.registerLazySingleton(() => GetInAppPurchaseProducts(sl()));
  sl.registerLazySingleton(() => BuyProducts(sl()));
  sl.registerLazySingleton(() => GetCompletePurchase(sl()));
  sl.registerLazySingleton(() => VerifyPaymentStatusUsecase(sl()));
  sl.registerLazySingleton(() => ListenPurchaseUpdates(sl()));
  sl.registerLazySingleton(() => GetNearBySitesUseCase(sl()));
  sl.registerLazySingleton(() => GetInviteTmoQrUseCase(sl()));
  sl.registerLazySingleton(() => GetInviteTmoEmailUseCase(sl()));
  sl.registerLazySingleton(() => GetCurrentLocationUseCase(sl()));
  sl.registerLazySingleton(() => GeneratePaymentIntentUseCase(sl()));
  sl.registerLazySingleton(() => GetAvailablePurchaseOptionUseCase(sl()));
  sl.registerLazySingleton(() => SearchByPhotoAlbumNameUsecase(sl()));
  sl.registerLazySingleton(() => GetRegionalSitesUseCase(sl()));
  sl.registerLazySingleton(() => GetChangeLocationUseCase(sl()));
  sl.registerLazySingleton(() => CheckBackgroundServiceRunningUseCase(sl()));
  sl.registerLazySingleton(() => GetLanguageOptionUseCase(sl()));
  sl.registerLazySingleton(() => ShareSiteEnmailUseCase(sl()));
  sl.registerLazySingleton(() => GetEncriptedSiteIdUseCase(sl()));
  sl.registerLazySingleton(() => GetSitePreviewEncriptedIdUsecase(sl()));
  // Repository
  sl.registerLazySingleton<LocationRepository>(
    () => LocationRepositoryImpl(
      locationDataSource: sl(),
      remoteDataSource: sl(),
      networkInfo: sl(),
     datasource:  sl()
    ),
  );

  // Datasources
  sl.registerLazySingleton<IapLocalDataSource>(() => IapLocalDataSource());
  sl.registerLazySingleton<RegionalNotificationRepository>(
        () => RegionalNotificationRepositoryImpl(
      remoteDataSource: sl(),
      networkInfo: sl(),
    ),
  );

  //132201002468

  // Data sources
  sl.registerLazySingleton<LocationDataSource>(
    () => LocationDataSourceImpl(),
  );
  sl.registerLazySingleton<ExploreRemoteDataSource>(
    () => ExploreRemoteDataSourceImpl(client: sl()),
  );
  //Feature -Site Preview
  //Bloc
  sl.registerFactory(
    () => SitePreviewBloc(sl(), sl(), sl(), sl(), sl(), sl(), sl(), sl(),sl()),
  );
  // Use cases
  sl.registerLazySingleton(() => SitePreviewUseCase(sl()));
  sl.registerLazySingleton(() => AddToFavouriteUseCase(sl()));
  sl.registerLazySingleton(() => AddToVisitedSiteUsecase(sl()));
  sl.registerLazySingleton(() => AddToSavePhotoUsecase(sl()));
  sl.registerLazySingleton(() => RemoveFromFavouriteUsecase(sl()));
  sl.registerLazySingleton(() => LocalDataUserUseCase(sl()));
  sl.registerLazySingleton(() => SubmitRatingUseCase(sl()));
  sl.registerLazySingleton(() => SubmitReportContentUsecase(sl()));

  // Repository
  sl.registerLazySingleton<SitePreviewRepository>(
    () => SitePreviewRepositoryImpl(
      remoteDataSource: sl(),
      localDataSource: sl(),
      networkInfo: sl(),
    ),
  );

  sl.registerLazySingleton<SitePreviewRemoteDataSource>(
    () => SitePreviewRemoteDataSourceImpl(client: sl()),
  );
  sl.registerLazySingleton<PreviewLocalDataSource>(
    () => PreviewLocalDataSourceImpl(
        sharedPreferences: sl(), secureStorage: sl()),
  );

  //Features - User
  // Bloc
  sl.registerFactory(
    () => SignInBloc(sl(), sl()),
  );
  // Use cases
  sl.registerLazySingleton(() => GetCachedUserUseCase(sl()));
  sl.registerLazySingleton(() => SignInUseCase(sl()));

  // sl.registerLazySingleton(() => SignOutUseCase(sl()));
  // Repository
  sl.registerLazySingleton<SignInRepository>(
    () => SignInRepositoryImpl(
      remoteDataSource: sl(),
      localDataSource: sl(),
      networkInfo: sl(),
    ),
  );
  // Data source
  sl.registerLazySingleton<SignInLocalDataSource>(
    () => UserLocalDataSourceImpl(sharedPreferences: sl(), secureStorage: sl()),
  );
  sl.registerLazySingleton<SignInRemoteDataSource>(
    () => UserRemoteDataSourceImpl(client: sl()),
  );

//Features - Home
  // Bloc
  // sl.registerFactory(()=>HomeBloc());
  //Features - Forget
  // Bloc
  sl.registerFactory(() => ForgetPasswordBloc(sl()));

  // Use cases
  sl.registerLazySingleton(() => ForgetPasswordUseCase(sl()));

  // Repository
  sl.registerLazySingleton<ForgetPasswordRepository>(
    () => ForgetPasswordRepositoryImpl(
      remoteDataSource: sl(),
      networkInfo: sl(),
    ),
  );
  // Data sources
  sl.registerLazySingleton<ForgetPasswordRemoteDataSource>(
    () => ForgetPasswordRemoteDataSourceImpl(client: sl()),
  );

  sl.registerLazySingleton(() => MeProfileBloc(sl(), sl(), sl<BottomNavigationBloc>()));

  // Use cases
  sl.registerLazySingleton(() => LocalOrganizationDataUseCase(sl()));
  sl.registerLazySingleton(() => GetProfileDataUsecase(sl()));

  // Repository
  sl.registerLazySingleton<MeProfileRepository>(
    () => MeProfileRepositoryImpl(
        localDataSource: sl(), remoteDetailSource: sl(), networkInfo: sl()),
  );
  // Data sources
  sl.registerLazySingleton<MeProfileLocalDataSource>(() =>
      MeProfileLocalDataSourceImpl(
          sharedPreferences: sl(), secureStorage: sl()));
  sl.registerLazySingleton<MeProfileRemoteDetailSource>(
    () => MeProfileRemoteDetailSourceImpl(client: sl()),
  );

  // Consumer home

  sl.registerFactory(() => OrganizationBloc(sl(), sl(),sl<BottomNavigationBloc>()));

  //Features - confirm otp
  // Bloc
  sl.registerFactory(() => ConfirmOtpBloc(sl(), sl()));

  // Use cases
  sl.registerLazySingleton(() => ConfirmOtpUsecase(sl()));
  sl.registerLazySingleton(() => ResendOtpUsecase(sl()));

  // Repository
  sl.registerLazySingleton<ConfirmOtpRepository>(
    () => ConfirmOtpRepositoryImpl(
      remoteDataSource: sl(),
      networkInfo: sl(),
    ),
  );
  // Data sources
  sl.registerLazySingleton<ConfirmOtpRemoteDataSource>(
    () => ConfirmOtpRemoteDataSourceImpl(client: sl()),
  );

  //Features - reset password
  // Bloc
  sl.registerFactory(() => ResetPasswordBloc(sl()));

  // Use cases
  sl.registerLazySingleton(() => ResetPasswordUseCase(sl()));

  // Repository
  sl.registerLazySingleton<ResetPasswordRepository>(
    () => ResetPasswordRepositoryImpl(
      remoteDataSource: sl(),
      networkInfo: sl(),
    ),
  );
  // Data sources
  sl.registerLazySingleton<ResetPasswordRemoteDataSource>(
    () => ResetPasswordRemoteDataSourceImpl(client: sl()),
  );

  //Features - Signup
  // Bloc
  sl.registerFactory(() => SignupBloc(sl(), sl(), sl()));

  // Use cases
  sl.registerLazySingleton(() => ConsumerSignUpUsecase(sl()));
  sl.registerLazySingleton(() => GetSitePreferenceUseCase(sl()));
  sl.registerLazySingleton(() => GetLanguages(sl()));


  // Repository
  sl.registerLazySingleton<SignupRepository>(
    () => SignupRepositoryImpl(
      remoteDataSource: sl(),
      localDataSource: sl(),
      networkInfo: sl(),
    ),
  ); // Data sources
  sl.registerLazySingleton<SignupLocalDataSource>(
    () =>
        SignupLocalDataSourceImpl(sharedPreferences: sl(), secureStorage: sl()),
  );
  sl.registerLazySingleton<SignupRemoteDataSource>(
    () => SignupRemoteDataSourceImpl(client: sl()),
  );

  //Features - Email verification
  // Bloc
  sl.registerFactory(() => EmailVerificationBloc(sl(), sl()));

  // Use cases
  sl.registerLazySingleton(() => EmailVerifyUseCase(sl()));
  sl.registerLazySingleton(() => ResendEmailVerifyUseCase(sl()));

  // Repository
  sl.registerLazySingleton<EmailVerifyRepository>(
    () => EmailVerifyRepositoryImpl(
      remoteDataSource: sl(),
      networkInfo: sl(),
    ),
  );

  sl.registerLazySingleton<EmailVerifyRemoteDataSource>(
    () => EmailVerifyRemoteDataSourceImpl(client: sl()),
  );

  //Features - Forget
  // Bloc
  sl.registerFactory(() => VerifyOtpBloc(sl(), sl()));

  // Use cases
  sl.registerLazySingleton(() => VerifyOtpUseCase(sl()));
  sl.registerLazySingleton(() => ResendOtpUseCase(sl()));

  // Repository
  sl.registerLazySingleton<VerifyOtpRepository>(
    () => VerifyOtpRepositoryImpl(
      remoteDataSource: sl(),
      locatDataSource: sl(),
      networkInfo: sl(),
    ),
  );
  // Data sources
  sl.registerLazySingleton<VerifyOtpLocalDataSource>(
    () => VerifyOtpLocalDataSourceImpl(
        sharedPreferences: sl(), secureStorage: sl()),
  );
  sl.registerLazySingleton<VerifyOtpRemoteDataSource>(
    () => VerifyOtpRemoteDataSourceImpl(client: sl()),
  );

  //Features - Setting
  // Bloc
  sl.registerFactory(() => FavouritesBloc(sl()));

  // Use cases
  sl.registerLazySingleton(() => GetFavouritesUsecase(sl()));

  // Repository
  sl.registerLazySingleton<FavoritesRepository>(() =>
      TmoFavouritesSitesRepoImpl(remoteDataSource: sl(), networkInfo: sl()));

  // Data sources
  sl.registerLazySingleton<FavouritesRemoteDataSource>(
      () => FavouritesRemoteDataSourceImpl(sl()));

  //Features - Visited
  // Bloc
  sl.registerFactory(() => VisitedBloc(sl()));

  // Use cases
  sl.registerLazySingleton(() => GetVisitedUsecase(sl()));

  // Repository
  sl.registerLazySingleton<VisitedRepository>(
      () => VisitedSitesRepoImpl(remoteDataSource: sl(), networkInfo: sl()));

  // Data sources
  sl.registerLazySingleton<VisitedRemoteDataSource>(
      () => VisitedRemoteDataSourceImpl(sl()));

  //Features - Add Traveler Connection
  // Bloc
  sl.registerFactory(() => AddTravelerConnectionBloc(sl()));

  // Use cases
  sl.registerLazySingleton(() => AddTravelerConnectionUsecase(sl()));
  // Repository
  sl.registerLazySingleton<AddTravelerConnectionRepository>(() =>
      AddTravelerConnectionRepositoryImpl(
          remoteDataSource: sl(), networkInfo: sl()));

  // Data sources
  sl.registerLazySingleton<AddConnectionRemoteDetailSource>(
      () => AddConnectionRemoteDataSourceImpl(dio: sl()));

  //Features - Travelers
  // Bloc
  sl.registerFactory(() => TravelersItemBloc(sl(), sl(), sl()));

  // Use cases
  sl.registerLazySingleton(() => AddTravelersItemUsecase(sl()));
  sl.registerLazySingleton(() => RemoveConnectionTravelersItemUsecase(sl()));
  sl.registerLazySingleton(() => GetConnectedTravelersUsecases(sl()));

  // Repository
  sl.registerLazySingleton<TravelersItemRepository>(() =>
      TravelersItemRepositoryImpl(remoteDataSource: sl(), networkInfo: sl()));

  // Data sources
  sl.registerLazySingleton<TravelersItemRemoteDataSource>(
      () => TravelersItemRemoteDataSourceImpl(client: sl()));

  //Features - QR Code Scanner
  // Bloc
  sl.registerFactory(() => QRCodeScannerBloc(sl(), sl(), sl(),sl(), sl(), sl(), sl(), sl(),sl()));

  // Use cases
  sl.registerLazySingleton(() => AddQRCodeScannerUsecase(sl()));
  sl.registerLazySingleton(() => RemoveQRCodeScannerUsecase(sl()));
  sl.registerLazySingleton(() => GetQRCodeScannerUsecases(sl()));
  sl.registerLazySingleton(() => GetQrCodeScannerSitePhotoDetailUsecases(sl()));

  // Repository
  sl.registerLazySingleton<QRCodeScannerRepository>(() =>
      QRCodeScannerRepositoryImpl(remoteDataSource: sl(), networkInfo: sl()));

  // Data sources
  sl.registerLazySingleton<QRCodeScannerRemoteDataSource>(
      () => QRCodeScannerRemoteDataSourceImpl(client: sl()));

  //Features - Organizations Item
  // Bloc
  sl.registerFactory(() => OrganizationsItemBloc(sl(), sl()));

  // Use cases
  sl.registerLazySingleton(() => DeleteOrganizationsItemUsecase(sl()));
  sl.registerLazySingleton(() => GetOrganizationsItemUsecases(sl()));

  // Repository
  sl.registerLazySingleton<OrganizationsItemRepository>(() =>
      OrganizationsItemRepositoryImpl(
          remoteDataSource: sl(), networkInfo: sl()));

  // Data sources
  sl.registerLazySingleton<OrganizationsItemRemoteDataSource>(
      () => OrganizationsItemRemoteDataSourceImpl(client: sl()));

  //Features - Organizations Add Item
  // Bloc
  sl.registerFactory(() => OrganizationsAddItemBloc(sl(), sl()));

  // Use cases
  sl.registerLazySingleton(() => DeleteOrganizationsAddItemUsecase(sl()));
  sl.registerLazySingleton(() => GetOrganizationsAddItemUsecases(sl()));

  // Repository
  sl.registerLazySingleton<OrganizationsAddItemRepository>(() =>
      OrganizationsAddItemRepositoryImpl(
          remoteDataSource: sl(), networkInfo: sl()));

  // Data sources
  sl.registerLazySingleton<OrganizationsAddItemRemoteDataSource>(
      () => OrganizationsAddItemRemoteDataSourceImpl(client: sl()));

//Features - Home MyTravels
  // Bloc
  sl.registerFactory(() => HomeMyTravelsBloc(sl(), sl(),sl()));

  // Use cases
  sl.registerLazySingleton(() => GetHomeMyTravelsUsecase(sl()));
  sl.registerLazySingleton(() => ActionHomeMyTravelsUsecase(sl()));
  // Repository
  sl.registerLazySingleton<HomeMyTravelsRepository>(() =>
      HomeMyTravelsRepositoryImpl(remoteDataSource: sl(), networkInfo: sl()));

  // Data sources
  sl.registerLazySingleton<HomeMyTravelsRemoteDataSource>(
      () => HomeMyTravelsRemoteDataSourceImpl(client: sl()));

  //Features - Home Invitations
  // Bloc
  sl.registerFactory(() => HomeInvitationsBloc(sl(), sl()));

  // Use cases
  sl.registerLazySingleton(() => GetHomeInvitationsUsecase(sl()));
  sl.registerLazySingleton(() => AcceptRejectHomeInvitationsUsecase(sl()));
  // Repository
  sl.registerLazySingleton<HomeInvitationsRepository>(() =>
      HomeInvitationsRepositoryImpl(remoteDataSource: sl(), networkInfo: sl()));

  // Data sources
  sl.registerLazySingleton<HomeInvitationsRemoteDataSource>(
      () => HomeInvitationsRemoteDataSourceImpl(client: sl()));

  //Features - Organization DetailBloc
  // Bloc
  sl.registerFactory(() => OrganizationDetailBloc(sl(), sl(), sl(), sl(), sl(), sl()));

  // Use cases
  sl.registerLazySingleton(() => GetOrganizationDetailUsecase(sl()));
  sl.registerLazySingleton(() => FollowOrganizationDetailUsecase(sl()));
  // Repository
  sl.registerLazySingleton<OrganizationDetailRepository>(() =>
      OrganizationDetailRepositoryImpl(
          remoteDataSource: sl(), networkInfo: sl()));
  sl.registerLazySingleton<SitePreviewRepo>(
        () => SitePreviewRepoImpl( remoteDataSource: sl(), networkInfo: sl()));

  // Data sources
  sl.registerLazySingleton<OrganizationDetailRemoteDataSource>(
      () => OrganizationDetailRemoteDataSourceImpl(client: sl()));
  //Features - SavePhoto
  // Bloc
  sl.registerFactory(() => SavePhotoBloc(sl()));

  // Use cases
  sl.registerLazySingleton(() => GetSavePhotoUsecase(sl()));
  sl.registerLazySingleton(() => GetSitePreviewUseCase(sl()));
  // Repository
  sl.registerLazySingleton<SavePhotoRepository>(
      () => SavePhotoRepoImpl(remoteDataSource: sl(), networkInfo: sl()));

  // Data sources
  sl.registerLazySingleton<SavePhotoRemoteDataSource>(
      () => SavePhotoRemoteDataSourceImpl(sl()));
  sl.registerLazySingleton<ThemeBloc>(
    () => ThemeBloc(sl<SharedPreferences>()),
  );
  sl.registerLazySingleton<SitePreviewDeepLinkingRemoteDataSource>(
        () => SitePreviewDeepLinkingRemoteDataSourceImpl(client: sl()),
  );

  sl.registerFactory(()=>SiteMapPreviewBloc(sl(), sl(), sl()));

  //Features - Profile
  // Bloc
  sl.registerFactory(() => ProfileBloc(sl(), sl(), sl(), sl(), sl(), sl(),sl(),sl(),sl(),sl(),sl()));

  // Use cases
  sl.registerLazySingleton(() => ChangePasswordUsecase(sl()));
  sl.registerLazySingleton(() => SignoutUsecase(sl()));
  sl.registerLazySingleton(() => DeleteAccountUsecase(sl()));
  sl.registerLazySingleton(() => ConsumerProfileUpdateUsecase(sl()));
  sl.registerLazySingleton(() => GetProfileSummaryUsecase(sl()));
  sl.registerLazySingleton(() => UpdateProfileSummaryUsecase(sl()));
  sl.registerLazySingleton(() => DeleteProfileSummaryUsecase(sl()));
  // sl.registerLazySingleton(() => GetLanguages(sl()));
  // Repository
  sl.registerLazySingleton<ProfileRepository>(
    () => ProfileRepositoryImpl(localDataSource: sl(), remoteDataSource: sl()),
  );
  // Data sources
  sl.registerLazySingleton<ProfileLocalDetailSource>(() =>
      ProfileLocalDetailSourceImpl(
          sharedPreferences: sl(), secureStorage: sl()));

  sl.registerLazySingleton<ProfileRemoteDetailSource>(
      () => ProfileRemoteDetailSourceImpl(dio: sl()));

  //Features - car animation
  // Bloc
  sl.registerFactory(() => CarAnimationBloc());


//Features - Setting
  // Bloc
  sl.registerFactory(() => PersonalSettingBloc(sl(), sl()));

  // Use cases
  sl.registerLazySingleton(() => PersonalSettingUpdateUsecase(sl()));

  // Repository
  sl.registerLazySingleton<PersonalSettingRepository>(
      () => PersonalSettingRepositoryImpl(remoteDataSource: sl()));

  // Data sources
  sl.registerLazySingleton<PersonalSettingRemoteDetailSource>(
      () => PersonalSettingRemoteDetailSourceImpl(dio: sl()));


  //Features - Traveler user detail
  // Bloc
  sl.registerFactory(() => TravelerUserDetailBloc(sl(), sl(), sl(), sl(), sl()));

  // Use cases
  sl.registerLazySingleton(() => GetTravelerDetailUsecases(sl()));

  // Repository
  sl.registerLazySingleton<TravelerUserDetailRepository>(
          () => TravelerUserDetailRepositoryImpl(remoteDataSource: sl(), networkInfo: sl()));

  // Data sources
  sl.registerLazySingleton<TraverlDetailRemoteDataSource>(
          () => TravelerDetailRemoteDataSourceImpl( client: sl()));

  // DirectionScreen
  sl.registerFactory(() => DirectionScreenBloc(sl(), sl(), sl(), sl(),sl()));

  // Use cases
  sl.registerLazySingleton(() => GetShortesPreviewPathUseCase(sl()));
  sl.registerLazySingleton(() => GetStepsUseCase(sl()));

  // Repository
  sl.registerLazySingleton<DirectionRepository>(
    () => DirectionRepositoryImpl(remoteDataSource: sl(), networkInfo: sl()),
  );
  // Data sources

  sl.registerLazySingleton<DirectionsRemoteDataSource>(
      () => DirectionRemoteDataSourceImpl());


  // PurchaseHistoryScreen
  //Bloc
  sl.registerFactory(() => PurchaseHistoryBloc(sl()));

  // Use cases
  sl.registerLazySingleton(() => GetPurchaseHistoryUseCase(sl()));

  // Repository
  sl.registerLazySingleton<PurchaseHistoryRepository>(
        () => PurchaseHistoryRepositoryImpl(remoteDataSource: sl(), networkInfo: sl()),
  );
  // Data sources

  sl.registerLazySingleton<PurchaseHistoryRemoteDataSource>(
          () => PurchaseHistoryRemoteDataSourceImpl(client: sl()));


  // NotificationListScreen
  //Bloc
  sl.registerFactory(() => NotificationListBloc(sl(),sl(),sl(),sl(),sl()));

  // Use cases
  sl.registerLazySingleton(() =>GetNotificationListUsecase(sl()));


  // Repository
  sl.registerLazySingleton<NotificationListRepository>(
        () => NotificationListRepositoryImpl(networkInfo: sl(), remoteDetailSource: sl()),
  );
  // Data sources

  sl.registerLazySingleton<NotificationListRemoteDetailSource>(
          () => NotificationListRemoteDetailSourceImpl(client: sl()));





  ///***********************************************
  ///! Core
  /// sl.registerLazySingleton(() => InputConverter());
  sl.registerLazySingleton<NetworkInfo>(() => NetworkInfoImpl(sl()));

  ///! External
  final sharedPreferences = await SharedPreferences.getInstance();
  const secureStorage = FlutterSecureStorage(
    iOptions: IOSOptions(
      accessibility: KeychainAccessibility.first_unlock,
    ),
    aOptions: AndroidOptions(
      encryptedSharedPreferences: true,
    ),
  );
  sl.registerSingleton<SharedPreferences>(sharedPreferences);
  sl.registerSingleton<FlutterSecureStorage>(secureStorage);

  // Perform one-time keychain cleanup on first launch to ensure fresh state
  if (sharedPreferences.getBool('is_first_app_launch1') ?? true) {
    await secureStorage.deleteAll();
    await sharedPreferences.setBool('is_first_app_launch1', false);
  }

  sl.registerLazySingleton(() => InternetConnectionChecker());
}
