import 'dart:io';
import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:tmo_institution/features/Activity/presentation/bloc/activity_bloc.dart';
import 'package:tmo_institution/features/Activity/presentation/pages/activity_history_screen.dart';
import 'package:tmo_institution/features/Email_verification/presentation/bloc/email_verification_bloc.dart';
import 'package:tmo_institution/features/Email_verification/presentation/pages/email_verification_screen.dart';
import 'package:tmo_institution/features/collection/collection_3D_detail/presentation/bloc/collection_three_dimension_detail_bloc.dart';
import 'package:tmo_institution/features/collection/collection_3D_detail/presentation/pages/collection_three_dimension_detail.dart';
import 'package:tmo_institution/features/collection/collection_acquisition/data/models/CollectionAcquisitionDataItems.dart';
import 'package:tmo_institution/features/collection/collection_acquisition/presentation/bloc/collection_acquisition_bloc.dart';
import 'package:tmo_institution/features/collection/collection_acquisition/presentation/pages/collection_acquisition_screen.dart';
import 'package:tmo_institution/features/collection/collection_create_new_item/presentation/bloc/collection_create_new_bloc.dart';
import 'package:tmo_institution/features/collection/collection_item/presentation/pages/collection_sub_list_screen.dart';
import 'package:tmo_institution/features/collection/collection_item/data/models/CollectionItemData.dart';
import 'package:tmo_institution/features/collection/collection_item_number/presentation/bloc/collection_item_number_bloc.dart';
import 'package:tmo_institution/features/collection/collection_item_number/presentation/pages/collection_item_number_list_screen.dart';
import 'package:tmo_institution/features/collection/collection_move_this_item/data/models/CollectionMoveThisItemDataItems.dart';
import 'package:tmo_institution/features/collection/collection_move_this_item/presentation/bloc/collection_move_this_item_bloc.dart';
import 'package:tmo_institution/features/collection/collection_move_this_item/presentation/pages/collection_move_this_item_being_moved.dart';
import 'package:tmo_institution/features/collection/collection_move_this_item/presentation/pages/collection_move_this_item_screen.dart';
import 'package:tmo_institution/features/collection/collection_move_this_item/presentation/pages/collection_move_this_item_source_entity_screen.dart';
import 'package:tmo_institution/features/collection/collection_move_this_item/presentation/pages/collection_move_this_item_source_person_entity_screen.dart';
import 'package:tmo_institution/features/collection/collection_movement_history/data/models/CollectionMovementHistoryDataItems.dart';
import 'package:tmo_institution/features/collection/collection_movement_history/presentation/bloc/collection_movement_history_bloc.dart';
import 'package:tmo_institution/features/collection/collection_movement_history/presentation/pages/collection_movement_history_screen.dart';
import 'package:tmo_institution/features/collection/collection_view/presentation/widgets/trimmer_view_screen.dart';
import 'package:tmo_institution/features/collection/source/collelction_source/data/models/SourceDataItems.dart';
import 'package:tmo_institution/features/collection/source/collelction_source/presentation/bloc/source_bloc.dart';
import 'package:tmo_institution/features/collection/source/collelction_source/presentation/pages/source_main_screen.dart';
import 'package:tmo_institution/features/collection/collection_3D/presentation/bloc/collection_three_dimension_bloc.dart';
import 'package:tmo_institution/features/collection/collection_3D/presentation/pages/collection_three_dimension.dart';
import 'package:tmo_institution/features/collection/collection_attachment/presentation/bloc/collection_attachment_bloc.dart';
import 'package:tmo_institution/features/collection/collection_attachment/presentation/pages/collection_attachment.dart';
import 'package:tmo_institution/features/collection/collection_attachment/presentation/pages/collection_attachment_detail.dart';
import 'package:tmo_institution/features/collection/collection_barcode/data/models/CreateBarcodeData.dart';
import 'package:tmo_institution/features/collection/collection_barcode/presentation/bloc/collection_barcode_bloc.dart';
import 'package:tmo_institution/features/collection/collection_barcode/presentation/pages/collection_barcode_list_screen.dart';
import 'package:tmo_institution/features/collection/collection_category/data/models/createCategory/CreateCategoryData.dart';
import 'package:tmo_institution/features/collection/collection_category/presentation/bloc/collection_category_bloc.dart';
import 'package:tmo_institution/features/collection/collection_category/presentation/pages/category_list_screen.dart';
import 'package:tmo_institution/features/collection/collection_condition/data/models/ConditionListDataItem.dart';
import 'package:tmo_institution/features/collection/collection_condition/presentation/bloc/collection_condition_bloc.dart';
import 'package:tmo_institution/features/collection/collection_condition/presentation/pages/condition_list_screen.dart';
import 'package:tmo_institution/features/collection/collection_create_3D/presentation/bloc/collection_create_three_dimension_bloc.dart';
import 'package:tmo_institution/features/collection/collection_create_3D/presentation/pages/collection_create_three_dimension.dart';
import 'package:tmo_institution/features/collection/collection_item/data/models/CollectionDataItems.dart';
import 'package:tmo_institution/features/collection/collection_item/presentation/bloc/collection_item_bloc.dart';
import 'package:tmo_institution/features/collection/collection_item/presentation/pages/collection_item_screen.dart';
import 'package:tmo_institution/features/collection/collection_item_type/data/models/CollectionItemTypeListDataItem.dart';
import 'package:tmo_institution/features/collection/collection_item_type/presentation/bloc/collection_item_type_bloc.dart';
import 'package:tmo_institution/features/collection/collection_item_type/presentation/pages/collection_item_type_list_screen.dart';
import 'package:tmo_institution/features/collection/collection_location/data/models/CollectionLocationItems.dart';
import 'package:tmo_institution/features/collection/collection_media/presentation/bloc/collection_media_bloc.dart';
import 'package:tmo_institution/features/collection/collection_media/presentation/pages/collection_media.dart';
import 'package:tmo_institution/features/collection/collection_media_detail/presentation/bloc/collection_media_detail_bloc.dart';
import 'package:tmo_institution/features/collection/collection_media_detail/presentation/pages/collection_media_detail.dart';
import 'package:tmo_institution/features/collection/collection_owner/data/models/CollectionOwnerDataItems.dart';
import 'package:tmo_institution/features/collection/collection_owner/presentation/bloc/collection_owner_bloc.dart';
import 'package:tmo_institution/features/collection/collection_owner/presentation/pages/collection_owner_screen.dart';
import 'package:tmo_institution/features/collection/collection_parent_set/data/models/CollectionParentSetListDataItem.dart';
import 'package:tmo_institution/features/collection/collection_parent_set/presentation/bloc/collection_parent_set_bloc.dart';
import 'package:tmo_institution/features/collection/collection_parent_set/presentation/pages/collection_parent_set_list_screen.dart';
import 'package:tmo_institution/features/collection/collection_sub_collection/data/models/SubCollectionListDataItems.dart';
import 'package:tmo_institution/features/collection/collection_sub_collection/presentation/bloc/sub_collection_list_bloc.dart';
import 'package:tmo_institution/features/collection/collection_sub_collection/presentation/pages/sub_collection_screen.dart';
import 'package:tmo_institution/features/collection/collection_view/presentation/bloc/collection_view_bloc.dart';
import 'package:tmo_institution/features/collection/collection_view/presentation/bloc/individual_collection_view_bloc.dart';
import 'package:tmo_institution/features/collection/collection_view/presentation/pages/collection_view_screen.dart';
import 'package:tmo_institution/features/collection/collection_view/presentation/pages/individual_collection_view_screen.dart';
import 'package:tmo_institution/features/collection/source/collelction_source_contact/data/models/SourceContactDataItems.dart';
import 'package:tmo_institution/features/collection/source/collelction_source_contact/presentation/bloc/source_contact_bloc.dart';
import 'package:tmo_institution/features/collection/source/collelction_source_contact/presentation/pages/source_contact_screen.dart';
import 'package:tmo_institution/features/collection/source/collelction_source_contact_entity_type/data/models/SourceContactEntityDataItems.dart';
import 'package:tmo_institution/features/collection/source/collelction_source_contact_entity_type/presentation/bloc/source_contact_entity_bloc.dart';
import 'package:tmo_institution/features/collection/source/collelction_source_contact_entity_type/presentation/pages/source_contact_entity_screen.dart';
import 'package:tmo_institution/features/collection/source/collelction_source_entity/data/models/SourceEntityDataItems.dart';
import 'package:tmo_institution/features/collection/source/collelction_source_entity/presentation/bloc/source_entity_bloc.dart';
import 'package:tmo_institution/features/collection/source/collelction_source_entity/presentation/pages/source_entity_screen.dart';
import 'package:tmo_institution/features/dashboard/presentation/bloc/bottom_navigation_bloc.dart';
import 'package:tmo_institution/features/collection/collection_location/presentation/pages/location_list_screen.dart';
import 'package:tmo_institution/features/direction/presentation/bloc/direction_screen_bloc.dart';
import 'package:tmo_institution/features/direction/presentation/pages/directions_outdoor_screen.dart';
import 'package:tmo_institution/features/direction/presentation/pages/directions_screen.dart';
import 'package:tmo_institution/features/me_profile/presentation/bloc/me_profile_bloc.dart';
import 'package:tmo_institution/features/organization/presentation/bloc/organization_bloc.dart';
import 'package:tmo_institution/features/organization_dashboard/presentation/bloc/organization_dashboard_bloc.dart';
import 'package:tmo_institution/features/organization_dashboard/presentation/pages/organization_dashboard_screen.dart';
import 'package:tmo_institution/features/organization_data/presentation/bloc/organization_data_bloc.dart';
import 'package:tmo_institution/features/organization_data/presentation/pages/export_data_screen.dart';
import 'package:tmo_institution/features/organization_data/presentation/pages/item_in_method_screen.dart';
import 'package:tmo_institution/features/organization_permission_sets/data/models/OrganizationPermissionDataItems.dart';
import 'package:tmo_institution/features/organization_permission_sets/data/models/OrganizationPermissionDetailResponse.dart';
import 'package:tmo_institution/features/organization_permission_sets/presentation/bloc/organization_permission_bloc.dart';
import 'package:tmo_institution/features/organization_permission_sets/presentation/pages/new_organization_permission_view.dart';
import 'package:tmo_institution/features/organization_permission_sets/presentation/pages/organization_permission_screen.dart';
import 'package:tmo_institution/features/organization_permission_sets/presentation/pages/organization_permission_select.dart';
import 'package:tmo_institution/features/organization_roles/data/models/OrganizationRoleResponse.dart';
import 'package:tmo_institution/features/organization_roles/data/models/new/OrganizationRoleDataItems.dart';
import 'package:tmo_institution/features/organization_roles/presentation/bloc/organization_role_bloc.dart';
import 'package:tmo_institution/features/organization_roles/presentation/pages/new_organization_role_view.dart';
import 'package:tmo_institution/features/organization_roles/presentation/pages/organization_role_screen.dart';
import 'package:tmo_institution/features/organization_settings/presentation/pages/crop_image_screen.dart';
import 'package:tmo_institution/features/organization_settings/presentation/pages/new_organization_description_screen.dart';
import 'package:tmo_institution/features/organization_settings/presentation/pages/organization_logo_image_screen.dart';
import 'package:tmo_institution/features/organization_user/presentation/bloc/organization_user_bloc.dart';
import 'package:tmo_institution/features/organization_user/presentation/pages/new_organization_user_view.dart';
import 'package:tmo_institution/features/organization_user/presentation/pages/organization_user_screen.dart';
import 'package:tmo_institution/features/organization_settings/presentation/pages/organization_home_image_screen.dart';
import 'package:tmo_institution/features/outdoorSitePreview/presentation/bloc/outdoor_site_preview_bloc.dart';
import 'package:tmo_institution/features/outdoorSitePreview/presentation/pages/outdoor_site_preview_details.dart';
import 'package:tmo_institution/features/plan_and_usage/licenses/presentation/bloc/plan_and_usage_licenses_bloc.dart';
import 'package:tmo_institution/features/plan_and_usage/licenses/presentation/pages/licenses_subscription_screen.dart';
import 'package:tmo_institution/features/plan_and_usage/licenses/presentation/pages/plan_and_usage_licenses_screen.dart';
import 'package:tmo_institution/features/plan_and_usage/organization_plan_and_usage/presentation/bloc/organization_plan_and_usage_bloc.dart';
import 'package:tmo_institution/features/plan_and_usage/organization_plan_and_usage/presentation/pages/organization_plan_and_usage_screen.dart';
import 'package:tmo_institution/features/plan_and_usage/organization_plan_and_usage/presentation/pages/organization_plan_detail_screen.dart';
import 'package:tmo_institution/features/plan_and_usage/organization_plan_and_usage/presentation/pages/organization_usage_detail_screen.dart';
import 'package:tmo_institution/features/profile/presentation/bloc/profile_bloc.dart';
import 'package:tmo_institution/features/profile/presentation/pages/ChatSupportScreen.dart';
import 'package:tmo_institution/features/profile/presentation/pages/change_password_screen.dart';
import 'package:tmo_institution/features/profile/presentation/pages/email_password_screen.dart';
import 'package:tmo_institution/features/profile/presentation/pages/personal_information_screen.dart';
import 'package:tmo_institution/features/profile/presentation/pages/profile_photo_screen.dart';
import 'package:tmo_institution/features/profile/presentation/pages/profile_screen.dart';
import 'package:tmo_institution/features/profile/presentation/pages/profile_setting_screen.dart';
import 'package:tmo_institution/features/profile/presentation/pages/team_members_screen.dart';
import 'package:tmo_institution/features/sitePreview/data/models/SiteDetailData.dart';
import 'package:tmo_institution/features/sitePreview/presentation/bloc/site_preview_bloc.dart';
import 'package:tmo_institution/features/sitePreview/presentation/pages/site_preview_details.dart';
import 'package:tmo_institution/features/sites/siteMapPreview/presentation/bloc/site_map_preview_bloc.dart';
import 'package:tmo_institution/features/sites/site_create/data/models/CreateSiteParams.dart';
import 'package:tmo_institution/features/sites/site_create/presentation/bloc/site_create_bloc.dart';
import 'package:tmo_institution/features/sites/site_create/presentation/pages/site_create_screen.dart';
import 'package:tmo_institution/features/sites/site_create/presentation/pages/site_region_level_screen.dart';
import 'package:tmo_institution/features/sites/site_duplicate/presentation/bloc/site_duplicate_bloc.dart';
import 'package:tmo_institution/features/sites/site_duplicate/presentation/pages/site_duplicate_screen_content_intended.dart';
import 'package:tmo_institution/features/sites/site_duplicate/presentation/pages/site_duplicate_screen_language.dart';
import 'package:tmo_institution/features/sites/site_duplicate/presentation/pages/site_duplicate_screen_length_content.dart';
import 'package:tmo_institution/features/sites/site_edit_image_details/presentation/bloc/site_edit_image_details_bloc.dart';
import 'package:tmo_institution/features/sites/site_edit_image_details/presentation/pages/site_edit_image_details_screen.dart';
import 'package:tmo_institution/features/sites/site_item/data/models/TmoSiteDataItems.dart';
import 'package:tmo_institution/features/sites/site_item/presentation/bloc/site_item_bloc.dart';
import 'package:tmo_institution/features/sites/site_item/presentation/pages/site_item_screen.dart';
import 'package:tmo_institution/features/sites/site_media_items/presentation/bloc/site_media_Items_bloc.dart';
import 'package:tmo_institution/features/sites/site_media_items/presentation/pages/site_media_Items_screen.dart';
import 'package:tmo_institution/features/sites/site_message/presentation/bloc/site_message_bloc.dart';
import 'package:tmo_institution/features/sites/site_message/presentation/pages/site_message_screen.dart';
import 'package:tmo_institution/features/sites/site_review_item/presentation/bloc/site_review_item_bloc.dart';
import 'package:tmo_institution/features/sites/site_review_item/presentation/pages/site_review_item_screen.dart';
import 'package:tmo_institution/features/sites/site_select_audio/presentation/bloc/site_select_audio_bloc.dart';
import 'package:tmo_institution/features/sites/site_select_audio/presentation/pages/site_select_audio_screen.dart';
import 'package:tmo_institution/features/sites/site_select_media/presentation/bloc/site_select_media_bloc.dart';
import 'package:tmo_institution/features/sites/site_select_media/presentation/pages/site_select_media_screen.dart';
import 'package:tmo_institution/features/sites/specific_users/data/models/SpecificUserData.dart';
import 'package:tmo_institution/features/sites/specific_users/presentation/bloc/specific_users_bloc.dart';
import 'package:tmo_institution/features/sites/specific_users/presentation/pages/specific_user_list_screen.dart';
import 'package:tmo_institution/features/splash/splash_screen.dart';
import 'package:tmo_institution/features/version/presentation/bloc/version_bloc.dart';
import 'package:tmo_institution/features/version/presentation/pages/version_screen.dart';
import '../../features/Activity/presentation/pages/activity_history_detail_screen.dart';
import '../../features/analytics/presentation/bloc/analytics_bloc.dart';
import '../../features/analytics/presentation/pages/analytics_screen.dart';
import '../../features/collection/collection_create_3D/presentation/pages/collection_create_three_dimension_upload.dart';
import '../../features/collection/collection_create_new_item/presentation/pages/collection_create_new_item.dart';
import '../../features/confirmOtp/presentation/bloc/confirm_otp_bloc.dart';
import '../../features/confirmOtp/presentation/pages/confrim_otp_screen.dart';
import '../../features/dashboard/presentation/pages/dashboard_screen.dart';
import '../../features/explore/data/models/tmo_site_near_by_items.dart';
import '../../features/explore/presentation/bloc/explore_bloc.dart';
import '../../features/explore/presentation/pages/explore_screen.dart';
import '../../features/forgotPassword/presentation/bloc/forget_password_bloc.dart';
import '../../features/forgotPassword/presentation/pages/forget_password_screen.dart';
import '../../features/collection/collection_location/presentation/bloc/location_bloc.dart';
import '../../features/me_profile/presentation/pages/me_profile_screen.dart';
import '../../features/organization/presentation/pages/organization_screen.dart';
import '../../features/organization_data/presentation/pages/item_out_method_screen.dart';
import '../../features/organization_data/presentation/pages/organization_data_screen.dart';
import '../../features/organization_data/presentation/pages/what_to_export_screen.dart';
import '../../features/organization_roles/data/models/organization_role/Create_organization_role_response.dart';
import '../../features/organization_settings/presentation/bloc/organization_setting_bloc.dart';
import '../../features/organization_settings/presentation/pages/new_user_email_screen.dart';
import '../../features/organization_settings/presentation/pages/organization_information_screen.dart';
import '../../features/organization_settings/presentation/pages/organization_setting_screen.dart';
import '../../features/organization_user/data/models/OrganizationUserDataItems.dart';
import '../../features/organization_user/data/models/OrganizationUserResponse.dart';
import '../../features/organization_user/presentation/bloc/createNewUser/organization_create_new_user_bloc.dart';
import '../../features/outdoor_immersive_content/presentation/bloc/outdoor_immersive_content_bloc.dart';
import '../../features/outdoor_immersive_content/presentation/pages/outdoor_immersive_content_screen.dart';
import '../../features/profile/presentation/pages/WebViewScreen.dart';
import '../../features/profile/presentation/pages/about_screen.dart';
import '../../features/profile/presentation/pages/distance_setting_screen.dart';
import '../../features/purachase_history/presentation/bloc/purchase_history_bloc.dart';
import '../../features/purachase_history/presentation/pages/purchase_history_list_screen.dart';
import '../../features/resetPassword/presentation/bloc/reset_password_bloc.dart';
import '../../features/resetPassword/presentation/pages/reset_password_screen.dart';
import '../../features/signin/presentation/bloc/signin_bloc.dart';
import '../../features/signin/presentation/pages/signin_screen.dart';
import '../../features/signup/presentation/bloc/signup_bloc.dart';
import '../../features/signup/presentation/pages/signup_screen.dart';
import '../../features/sitePreview/data/models/OrganizationTmoSitePhoto.dart';
import '../../features/siteVisitor/presentation/bloc/site_visitor_bloc.dart';
import '../../features/siteVisitor/presentation/pages/site_visitors_screen.dart';
import '../../features/sites/siteMapPreview/presentation/pages/site_map_preview_screen.dart';
import '../../features/sites/site_create/presentation/pages/site_langauge_screen.dart';
import '../../features/sites/site_create/presentation/pages/street_view.dart';
import '../../features/verifyOtp/presentation/bloc/verify_otp_bloc.dart';
import '../../features/verifyOtp/presentation/pages/verify_otp_screen.dart';

class AppRouter {
  AppRouter._();

  static String initial = "/explore";

  // Private navigators
  static final _rootNavigatorKey = GlobalKey<NavigatorState>();

  static final _shellNavigatorHome = GlobalKey<NavigatorState>(debugLabel: 'shellHome');
  static final _shellNavigatorSettings = GlobalKey<NavigatorState>(debugLabel: 'shellSignin');
  static final _shellNavigatorMe = GlobalKey<NavigatorState>(debugLabel: 'shellMe');

  // GoRouter configuration
  static final GoRouter router = GoRouter(
    initialLocation: initial,
    debugLogDiagnostics: true,
    navigatorKey: _rootNavigatorKey,
    routes: [
      GoRoute(path: "/", builder: (context, state) => const SplashScreen()),

      /// MainWrapper
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) => BlocProvider<BottomNavigationBloc>(
          create: (context) => GetIt.instance.get(),
          child: DashboardScreen(
            navigationShell: navigationShell,
          ),
        ),
        branches: [
          /// Brach Home
          StatefulShellBranch(
            navigatorKey: _shellNavigatorHome,
            routes: [
              GoRoute(
                  path: "/explore",
                  name: ExploreScreen.name,
                  builder: (context, state) =>BlocProvider<ExploreBloc>(
                    create: (context) =>  GetIt.I<ExploreBloc>(),
                   child:  ExploreScreen(),
  
                      ),
                  routes: [
                    GoRoute(
                        path: "sitepreview",
                        name: SitePreviewDetails.name,
                        builder: (context, state) {
                          String? id = state.uri.queryParameters['id'];
                          // TmoSiteNearByItems data = TmoSiteNearByItems.fromJson(
                          //     json.decode(itemData!));
                          return BlocProvider<SitePreviewBloc>(
                              create: (context) => GetIt.instance.get(),
                              child: SitePreviewDetails(
                                  id: int.parse(id!), fromExplorer: true));
                        }),
                    GoRoute(
                        path: "outdoorsitepreview",
                        name: OutdoorSitePreviewDetails.name,
                        builder: (context, state) {
                          String? id = state.uri.queryParameters['index'];

                          // TmoSiteNearByItems data = TmoSiteNearByItems.fromJson(
                          //     json.decode(itemData!));
                          return BlocProvider<OutdoorSitePreviewBloc>(
                              create: (context) {
                                final collectionBloc = GetIt.instance
                                    .get<OutdoorSitePreviewBloc>();
                                if (state.extra is SiteDetailData) {
                                  collectionBloc.selectedItem =
                                      state.extra as SiteDetailData;
                                }
                                return collectionBloc;
                              },
                              child: OutdoorSitePreviewDetails(
                                  index: int.parse(id!), fromExplorer: false));
                        }),
                    GoRoute(
                      path: '/outdoorImmersiveContent',
                      name: OutdoorImmersiveContentScreen.name,
                      builder: (context, state) {
                        return BlocProvider(
                          create: (context) {
                            final immersiveBloc = GetIt.instance.get<OutdoorImmersiveContentBloc>();
                            immersiveBloc.photoAlbumName =
                                state.uri.queryParameters['photoAlbumName'] ?? "";
                            if (state.extra is OrganizationTmoSitePhoto) {
                              immersiveBloc.photoData =
                              state.extra as OrganizationTmoSitePhoto;
                            }
                            return immersiveBloc;
                          },
                          child: OutdoorImmersiveContentScreen(
                              state.uri.queryParameters['photoAlbumName']),
                        );
                      },
                    ),

                    GoRoute(
                        path: "/directionOutdoor/:lat/:lng",
                        name: DirectionsOutdoorScreen.name,
                        builder: (context, state) {
                          // String index = state.uri.queryParameters['id'].toString();
                          return BlocProvider<DirectionScreenBloc>(
                            create: (context) => GetIt.instance.get(),
                            child: DirectionsOutdoorScreen(
                              items: state.extra as SiteDetailData,
                              currentLat:
                                  state.pathParameters["lat"].toString(),
                              currentLng:
                                  state.pathParameters["lng"].toString(),
                            ),
                          );
                        }),
                  ]),
              GoRoute(
                path: "/signin",
                name: SignInScreen.name,
                builder: (context, state) => BlocProvider<SignInBloc>(
                  create: (context) => GetIt.instance.get(),
                  child: const SignInScreen(),
                ),
                routes: [
                  GoRoute(
                    path: "signup",
                    name: SignUpScreen.name,
                    builder: (context, state) => BlocProvider<SignupBloc>(
                      create: (context) => GetIt.instance.get(),
                      child: const SignUpScreen(),
                    ),
                  ),
                  GoRoute(
                    path: "forgotpassword",
                    name: ForgotPasswordScreen.name,
                    builder: (context, state) =>
                        BlocProvider<ForgetPasswordBloc>(
                          create: (context) => GetIt.instance.get(),
                          child: const ForgotPasswordScreen(),
                        ),
                  ),
                  GoRoute(
                      path: "verifyotp",
                      name: VerifyOtpScreen.name,
                      builder: (context, state) {
                        final String? email =
                        state.uri.queryParameters['email'];
                        final String? password =
                        state.uri.queryParameters['password'];
                        return BlocProvider<VerifyOtpBloc>(
                          create: (context) => GetIt.instance.get(),
                          child: VerifyOtpScreen(
                            email: email!,
                            password: password!,
                          ),
                        );
                      }),
                  GoRoute(
                      path: "email-verification",
                      name: EmailVerificationScreen.name,
                      builder: (context, state) {
                        final String? email =
                        state.uri.queryParameters['email'];
                        final String? isSent = state.uri.queryParameters['isResend'];
                        return BlocProvider<EmailVerificationBloc>(
                          create: (context) => GetIt.instance.get(),
                          child: EmailVerificationScreen(emailId: email!, isSent: bool.parse(isSent??'false')),
                        );
                      }),
                  GoRoute(
                      path: "confirm-otp",
                      name: ConfirmOtpScreen.name,
                      builder: (context, state) {
                        final String? email =
                        state.uri.queryParameters['email'];
                        return BlocProvider<ConfirmOtpBloc>(
                          create: (context) => GetIt.instance.get(),
                          child: ConfirmOtpScreen(email: email!),
                        );
                      }),
                  GoRoute(
                      path: "confirm-reset",
                      name: ResetPasswordScreen.name,
                      builder: (context, state) {
                        final String? email =
                        state.uri.queryParameters['email'];
                        final String? otp = state.uri.queryParameters['otp'];
                        return BlocProvider<ResetPasswordBloc>(
                          create: (context) => GetIt.instance.get(),
                          child: ResetPasswordScreen(email: email!, otp: otp!),
                        );
                      }),
                  // GoRoute(
                  //   path: "organization",
                  //   name: "Organization",
                  //   builder: (context, state) {
                  //     return BlocProvider<CollectionViewPopupBloc>(
                  //       create: (context) =>
                  //           GetIt.instance.get<CollectionViewPopupBloc>(),
                  //       child: OrganizationScreen(),
                  //     );
                  //   },
                  // ),

                  GoRoute(
                    path: "organization",
                    name: OrganizationScreen.name,
                    builder: (context, state) => BlocProvider<OrganizationBloc>(
                      create: (context) => GetIt.instance.get(),
                      child: OrganizationScreen(),
                    ),
                  ),
                  GoRoute(
                    path: "dashboardScreen",
                    name: OrganizationDashboardScreen.name,
                    builder: (context, state) =>
                        BlocProvider<OrganizationDashboardBloc>(
                          create: (context) => GetIt.instance.get(),
                          child: const OrganizationDashboardScreen(),
                        ),
                    routes: const [],
                  ),

                  GoRoute(
                    path: "analytics-screen",
                    name: AnalyticsScreen.name,
                    builder: (context, state) => BlocProvider<AnalyticsBloc>(
                      create: (context) => GetIt.instance.get(),
                      child: AnalyticsScreen(),

                    ),
                    routes: [
                      GoRoute(
                        path: "site-visitor-screen",
                        name: SiteVisitorsScreen.name,
                        builder: (context, state) =>
                            BlocProvider<SiteVisitorBloc>(
                              create: (context) => GetIt.instance.get(), child: const SiteVisitorsScreen(),
                            ),),
                    ],
                  ),

                  GoRoute(
                      path: "organization-settings-screen",
                      name: OrganizationSettingsScreen.name,
                      builder: (context, state) =>
                          BlocProvider<OrganizationSettingsBloc>(
                            create: (context) => GetIt.instance.get(),
                            child: OrganizationSettingsScreen(),
                          ),
                      routes: [
                        GoRoute(
                            path: "OrganizationPlanAndUsageScreen",
                            name: OrganizationPlanAndUsageScreen.name,
                            builder: (context, state) =>
                                BlocProvider<OrganizationPlanAndUsageBloc>(
                                  create: (context) => GetIt.instance.get(),
                                  child: const OrganizationPlanAndUsageScreen(),
                                ),
                            routes: [
                              GoRoute(
                                path: "OrganizationPlanDetailScreen",
                                name: OrganizationPlanDetailScreen.name,
                                builder: (context, state) =>
                                    BlocProvider<OrganizationPlanAndUsageBloc>(
                                      create: (context) => GetIt.instance.get(),
                                      child: const OrganizationPlanDetailScreen(),
                                    ),
                              ),
                              GoRoute(
                                path: "OrganizationUsageDetailScreen",
                                name: OrganizationUsageDetailScreen.name,
                                builder: (context, state) =>
                                    BlocProvider<OrganizationPlanAndUsageBloc>(
                                      create: (context) => GetIt.instance.get(),
                                      child: const OrganizationUsageDetailScreen(),
                                    ),
                              ),
                              GoRoute(
                                path: "PlanAndUsageLicensesScreen",
                                name: PlanAndUsageLicensesScreen.name,
                                builder: (context, state) =>
                                    BlocProvider<PlanAndUsageLicensesBloc>(
                                      create: (context) => GetIt.instance.get(),
                                      child: const PlanAndUsageLicensesScreen(),
                                    ),
                              ),
                              GoRoute(
                                path: "LicensesSubscriptionScreen",
                                name: LicensesSubscriptionScreen.name,
                                builder: (context, state) =>
                                    BlocProvider<PlanAndUsageLicensesBloc>(
                                      create: (context) => GetIt.instance.get(),
                                      child: const LicensesSubscriptionScreen(),
                                    ),
                              ),

                            ]),
                        GoRoute(
                          path: "Home-screen-image",
                          name: OrganizationHomeImageScreen.name,
                          builder: (context, state) =>
                              BlocProvider<OrganizationSettingsBloc>(
                                create: (context) {
                                  final organizationPermissionBloc = GetIt.instance
                                      .get<OrganizationSettingsBloc>();

                                  // Check if state.extra contains the expected List<File>
                                  if (state.extra is File) {
                                    organizationPermissionBloc.bannerImage =
                                    state.extra as File;
                                  }
                                  return organizationPermissionBloc;
                                },
                                child: const OrganizationHomeImageScreen(),
                              ),
                          routes: [
                            GoRoute(
                              path: "CropImageScreen",
                              name: CropImageScreen.name,
                              builder: (context, state) {
                                final Map<String, dynamic> args =
                                state.extra as Map<String, dynamic>;
                                final File imageFile =
                                args['imageFile'] as File;
                                final double aspectRatio =
                                args['aspectRatio'] as double;
                                return CropImageScreen(
                                    imageFile: imageFile,
                                    aspectRatio: aspectRatio);
                              },
                            ),
                          ],
                        ),
                        GoRoute(
                            path: "organization-information-screen",
                            name: OrganizationInformationScreen.name,
                            builder: (context, state) =>
                                BlocProvider<OrganizationSettingsBloc>(
                                  create: (context) {
                                    final organizationPermissionBloc = GetIt.instance
                                        .get<OrganizationSettingsBloc>();

                                    // Check if state.extra contains the expected List<File>

                                    return organizationPermissionBloc;
                                  },
                                  child: const OrganizationInformationScreen(),
                                )
                        ),
                        GoRoute(
                          path: "Logo-screen-image",
                          name: OrganizationLogoImageScreen.name,
                          builder: (context, state) =>
                              BlocProvider<OrganizationSettingsBloc>(
                                create: (context) {
                                  final organizationPermissionBloc = GetIt.instance
                                      .get<OrganizationSettingsBloc>();

                                  // Check if state.extra contains the expected List<File>
                                  if (state.extra is File) {
                                    organizationPermissionBloc.bannerImage =
                                    state.extra as File;
                                  }
                                  return organizationPermissionBloc;
                                },
                                child: const OrganizationLogoImageScreen(),
                              ),
                          routes: const [],
                        ),
                        GoRoute(
                          path: "new-user_email",
                          name: NewUserEmailScreen.name,
                          builder: (context, state) =>
                              BlocProvider<OrganizationSettingsBloc>(
                                create: (context) => GetIt.instance.get(),
                                child: const NewUserEmailScreen(),
                              ),
                        ),
                        GoRoute(
                          path: "new-organization-description",
                          name: NewOrganizationDescriptionScreen.name,
                          builder: (context, state) =>
                              BlocProvider<OrganizationSettingsBloc>(
                                create: (context) => GetIt.instance.get(),
                                child: const NewOrganizationDescriptionScreen(),
                              ),
                        ),
                      ]),

                  GoRoute(
                    path: "organization-data-screen",
                    name: OrganizationDataScreen.name,
                    builder: (context, state) =>
                        BlocProvider<OrganizationDataBloc>(
                          create: (context) => GetIt.instance.get(),
                          child: OrganizationDataScreen(),
                        ),
                    routes: [
                      GoRoute(
                          path: "Organization-User",
                          name: OrganizationUserScreen.name,
                          builder: (context, state) =>
                              BlocProvider<OrganizationUserBloc>(
                                create: (context) => GetIt.instance.get(),
                                child: const OrganizationUserScreen(),
                              ),
                          routes: [
                            GoRoute(
                              path: "NewOrganizationUserView",
                              name: NewOrganizationUserView.name,
                              builder: (context, state) =>
                                  BlocProvider<OrganizationCreateNewUserBloc>(
                                    create: (context){
                                      final organizationCreateNewUserBloc = GetIt.instance.get<OrganizationCreateNewUserBloc>();
                                      if(state.extra is OrganizationUserItem) {
                                        organizationCreateNewUserBloc.editObj=state.extra as OrganizationUserItem;
                                      }
                                      return organizationCreateNewUserBloc;
                                         } ,
                                    child: NewOrganizationUserView(),
                                  ),
                            ),
                          ]),
                      GoRoute(
                          path: "Organization-Permission-Sets",
                          name: OrganizationPermissionScreen.name,
                          builder: (context, state) =>
                              BlocProvider<OrganizationPermissionBloc>(
                                create: (context) {
                                  final organizationPermissionBloc = GetIt
                                      .instance
                                      .get<OrganizationPermissionBloc>();

                                  // Check if state.extra contains the expected List<File>
                                  if (state.extra is OrganizationPermissionDataItems) {
                                    organizationPermissionBloc.editObj =
                                    state.extra
                                    as OrganizationPermissionDataItems;
                                  }
                                  return organizationPermissionBloc;
                                },
                                child: const OrganizationPermissionScreen(),
                              ),
                          routes: [
                            GoRoute(
                                path: "NewOrganizationPermissionView",
                                name: NewOrganizationPermissionView.name,
                                builder: (context, state) =>
                                    BlocProvider<OrganizationPermissionBloc>(
                                      create: (context) {
                                        final organizationPermissionBloc = GetIt
                                            .instance
                                            .get<OrganizationPermissionBloc>();

                                        // Check if state.extra contains the expected List<File>
                                        if (state.extra
                                        is OrganizationPermissionDataItems) {
                                          organizationPermissionBloc
                                              .editObj = state
                                              .extra
                                          as OrganizationPermissionDataItems;
                                        }
                                        return organizationPermissionBloc;
                                      },
                                      child: NewOrganizationPermissionView(),
                                    ),
                                routes: [
                                  GoRoute(
                                    path: "OrganizationPermissionSelectView",
                                    name: OrganizationPermissionSelectView.name,
                                    builder: (context, state) => BlocProvider<
                                        OrganizationPermissionBloc>(
                                      create: (context) {
                                        final organizationPermissionBloc = GetIt
                                            .instance
                                            .get<OrganizationPermissionBloc>();

                                        // Check if state.extra contains the expected List<File>
                                        if (state.extra
                                        is List<ModulePermission>) {
                                          organizationPermissionBloc
                                              .editModulePermissions =
                                          state.extra
                                          as List<ModulePermission>;
                                        }
                                        return organizationPermissionBloc;
                                      },
                                      child: OrganizationPermissionSelectView(),
                                    ),
                                  ),
                                ]),
                          ]),
                      GoRoute(
                          path: "Organization-Role",
                          name: OrganizationRoleScreen.name,
                          builder: (context, state) =>
                              BlocProvider<OrganizationRoleBloc>(
                                create: (context) => GetIt.instance.get(),
                                child: const OrganizationRoleScreen(),
                              ),
                          routes: [
                            GoRoute(
                              path: "NewOrganizationRoleView",
                              name: NewOrganizationRoleView.name,
                              builder: (context, state) =>
                                  BlocProvider<OrganizationRoleBloc>(
                                    create: (context) {
                                      final organizationRoleBloc = GetIt.instance
                                          .get<OrganizationRoleBloc>();

                                      // Check if state.extra contains the expected List<File>
                                      if (state.extra is OrganizationRoleDataItems) {
                                        organizationRoleBloc.editObj =
                                        state.extra as OrganizationRoleDataItems;
                                      }
                                      return organizationRoleBloc;
                                    },
                                    child: NewOrganizationRoleView(),
                                  ),
                            ),
                          ]),
                      GoRoute(
                          path: "export-data-screen",
                          name: ExportDataScreen.name,
                          builder: (context, state) =>
                              BlocProvider<OrganizationDataBloc>(
                                create: (context) => GetIt.instance.get(),
                                child: ExportDataScreen(),
                              ),
                          routes: [
                            GoRoute(
                              path: "what-to-export",
                              name: WhatToExportScreen.name,
                              builder: (context, state) =>
                                  BlocProvider<OrganizationDataBloc>(
                                    create: (context) => GetIt.instance.get(),
                                    child: WhatToExportScreen(),
                                  ),
                            ),
                          ]),
                      GoRoute(
                        path: "item-in-methode",
                        name: ItemInMethodeScreen.name,
                        builder: (context, state) =>
                            BlocProvider<OrganizationDataBloc>(
                              create: (context) => GetIt.instance.get(),
                              child: ItemInMethodeScreen(),
                            ),
                      ),
                      GoRoute(
                        path: "item-out-methode",
                        name: ItemOutMethodeScreen.name,
                        builder: (context, state) =>
                            BlocProvider<OrganizationDataBloc>(
                              create: (context) => GetIt.instance.get(),
                              child: ItemOutMethodeScreen(),
                            ),
                      ),
                    ],
                  ),

                  GoRoute(
                    path: "activity-screen",
                    name: ActivityHistoryScreen.name,
                    builder: (context, state) => BlocProvider<ActivityBloc>(
                      create: (context) => GetIt.instance.get(),
                      child: const ActivityHistoryScreen(),
                    ),
                    routes:  [
                      GoRoute(
                        path: "activity-history-detail",
                        name:
                        ActivityHistoryDetailScreen
                            .name,
                        builder: (context, state) =>
                            BlocProvider<
                                ActivityBloc>(
                              create: (context) {
                                final movementHistoryBloc =
                                GetIt.instance.get<ActivityBloc>();
                                if (state.extra is List) {
                                  movementHistoryBloc
                                      .mainImage =
                                  (state.extra as List)[0];
                                  movementHistoryBloc
                                      .collectionId =
                                  (state.extra as List)[1];
                                  movementHistoryBloc
                                      .childCollectionId =
                                  (state.extra as List)[2];

                                  print("subcollection--->${movementHistoryBloc.collectionId} ---${movementHistoryBloc.childCollectionId}");
                                }
                                return movementHistoryBloc;
                              },
                              child:
                              const ActivityHistoryDetailScreen(),
                            ),
                      )

                    ],
                  ),

                  //Collection list
                  GoRoute(
                      path: "collection-sub-list",
                      name: CollectionSubListScreen.name,
                      builder: (context, state) =>
                          BlocProvider<CollectionItemBloc>(
                            create: (context) => GetIt.instance.get(),
                            child: const CollectionSubListScreen(),
                          ),
                      routes: [
                        GoRoute(
                            path: "collection-item",
                            name: CollectionItemScreen.name,
                            builder: (context, state) =>
                                BlocProvider<CollectionItemBloc>(
                                  create: (context) {
                                    final collectionBloc = GetIt.instance
                                        .get<CollectionItemBloc>();

                                    // Check if state.extra contains the expected List<File>
                                    if (state.extra
                                    is SubCollectionListDataItems) {
                                      collectionBloc.organizationSubcollection =
                                      state.extra
                                      as SubCollectionListDataItems;
                                    }
                                    return collectionBloc;
                                  },
                                  child: const CollectionItemScreen(),
                                ),
                            routes: [
                              //Collection create - to creaet collection from collection list
                              GoRoute(
                                  path: "collection-createNewItem",
                                  name: CollectionCreateNewItem.name,
                                  builder: (context, state) =>
                                  // BlocProvider<CollectionCreateNewItemBloc>(
                                  //   create: (context) =>
                                  //       GetIt.instance.get(),
                                  //   child: const CollectionCreateNewItem(),
                                  // ),
                                  BlocProvider<CollectionCreateNewItemBloc>(
                                    create: (context) {
                                      final collectionBloc = GetIt.instance
                                          .get<
                                          CollectionCreateNewItemBloc>();

                                      // Check if state.extra contains the expected List<File>
                                      if (state.extra
                                      is SubCollectionListDataItems) {
                                        collectionBloc
                                            .organizationSubcollection =
                                        state.extra
                                        as SubCollectionListDataItems;
                                      }
                                      return collectionBloc;
                                    },
                                    child: const CollectionCreateNewItem(),
                                  ),
                                  routes: [
                                    GoRoute(
                                        path: "collection-view",
                                        name: CollectionViewScreen.name,
                                        builder: (context, state) =>
                                            BlocProvider<CollectionViewBloc>(
                                              create: (context) {
                                                final collectionBloc = GetIt
                                                    .instance
                                                    .get<CollectionViewBloc>();

                                                // Check if the extra data is of type CollectionDataItems
                                                if (state.extra
                                                is CollectionItemData) {
                                                  collectionBloc.editItemData =
                                                  state.extra
                                                  as CollectionItemData;
                                                }

// Check if the extra data is a List and has at least one element
                                                if (state.extra is List &&
                                                    (state.extra as List)
                                                        .isNotEmpty) {
                                                  var extraList =
                                                  state.extra as List;

                                                  // Extract the first item and check if it's a String
                                                  if (extraList[0] is String) {
                                                    collectionBloc
                                                        .nameController =
                                                    extraList[0] as String;
                                                  }

                                                  // Extract the second item if available and assign it
                                                  if (extraList.length >= 2 &&
                                                      extraList[1]
                                                      is CollectionItemTypeListDataItem) {
                                                    collectionBloc
                                                        .itemTypeSelectedItem =
                                                    extraList[1]
                                                    as CollectionItemTypeListDataItem;
                                                  }

                                                  // Extract the third item if available and assign it
                                                  if (extraList.length >= 3 &&
                                                      extraList[2] is int) {
                                                    collectionBloc.itemCount =
                                                    extraList[2] as int;
                                                  }

                                                  // Extract the fourth item if available and assign it
                                                  if (extraList.length >= 4 &&
                                                      extraList[3] is int) {
                                                    collectionBloc
                                                        .organizationCollectionId =
                                                    extraList[3] as int;
                                                  }
                                                  // Extract the fourth item if available and assign it
                                                  if (extraList.length >= 5 &&
                                                      extraList[4] is SubCollectionListDataItems) {
                                                    var subCollectionData =   extraList[4] as SubCollectionListDataItems;
                                                    for(int i=0;i<collectionBloc.itemCount;i++) {
                                                      print("ggg...  ${collectionBloc.itemCount}");
                                                      collectionBloc
                                                          .selectSubCollectionItem.add(subCollectionData);
                                                    }

                                                  }
                                                }
                                                return collectionBloc;
                                              },
                                              child:
                                              const CollectionViewScreen(),
                                            ),
                                        routes: [
                                          // Collection Item Number
                                          GoRoute(
                                            path: "collection-item-number",
                                            name: CollectionItemNumberListScreen
                                                .name,
                                            builder: (context, state) =>
                                                BlocProvider<
                                                    CollectionItemNumberBloc>(
                                                  create: (context) {
                                                    final itemNumberBloc =
                                                    GetIt.instance.get<
                                                        CollectionItemNumberBloc>();

                                                    // Check if state.extra contains the expected List<File>
                                                    if (state.extra is List) {
                                                      var extraList =
                                                      state.extra as List;
                                                      if (extraList.isNotEmpty &&
                                                          extraList.first is List<
                                                              TextEditingController>) {
                                                        List<String>
                                                        itemNumberStrings =
                                                        (extraList.first as List<
                                                            TextEditingController>)
                                                            .map((controller) =>
                                                        controller.text)
                                                            .toList();

                                                        itemNumberBloc
                                                            .itemNumberList =
                                                            itemNumberStrings;
                                                      }
                                                      if (extraList.length >= 2 &&
                                                          extraList[1] is String) {
                                                        itemNumberBloc
                                                            .selectedItem =
                                                        extraList[1];
                                                      }
                                                    }
                                                    return itemNumberBloc;
                                                  },
                                                  child:
                                                  CollectionItemNumberListScreen(),
                                                ),
                                          ),
                                          //Subcollection list - while creating collection
                                          GoRoute(
                                            path: "sub-collection-list",
                                            name: SubCollectionScreen.name,
                                            builder: (context, state){
                                              return  BlocProvider<
                                                  SubCollectionListBloc>(
                                                create: (context) {
                                                  final subCollectionBloc =
                                                  GetIt.instance.get<
                                                      SubCollectionListBloc>();

                                                  // Check if state.extra contains the expected SubCollectionListDataItems
                                                  if (state.extra
                                                  is SubCollectionListDataItems) {
                                                    subCollectionBloc
                                                        .selectedItem = state
                                                        .extra
                                                    as SubCollectionListDataItems;
                                                  }
                                                  return subCollectionBloc;
                                                },
                                                child: SubCollectionScreen(),
                                              );},
                                          ),

                                          //category list - while creating collection
                                          GoRoute(
                                            path: "category-list",
                                            name: CategoryListScreen.name,
                                            builder: (context, state) =>
                                                BlocProvider<
                                                    CollectionCategoryBloc>(
                                                  create: (context) {
                                                    final sourceTypeBloc =
                                                    GetIt.instance.get<
                                                        CollectionCategoryBloc>();

                                                    // Check if state.extra contains the expected List<File>
                                                    if (state.extra
                                                    is CreateCategoryData) {
                                                      sourceTypeBloc.selectedItem =
                                                      state.extra
                                                      as CreateCategoryData;
                                                    }
                                                    return sourceTypeBloc;
                                                  },
                                                  child: CategoryListScreen(),
                                                ),
                                          ),
                                          //Acquisition Screen list - while creating collection
                                          GoRoute(
                                            path: "acquisition",
                                            name: CollectionAcquisitionScreen
                                                .name,
                                            builder: (context, state) =>
                                                BlocProvider<
                                                    CollectionAcquisitionBloc>(
                                                  create: (context) {
                                                    final sourceTypeBloc =
                                                    GetIt.instance.get<
                                                        CollectionAcquisitionBloc>();
                                                    if (state.extra
                                                    is CollectionAcquisitionDataItems) {
                                                      sourceTypeBloc
                                                          .selectedItem = state
                                                          .extra
                                                      as CollectionAcquisitionDataItems;
                                                    }
                                                    return sourceTypeBloc;
                                                  },
                                                  child:
                                                  const CollectionAcquisitionScreen(),
                                                ),
                                          ),

                                          //Condition list - while creating collection
                                          GoRoute(
                                            path: "condition",
                                            name: ConditionListScreen.name,
                                            builder: (context, state) =>
                                                BlocProvider<
                                                    CollectionConditionBloc>(
                                                  create: (context) {
                                                    final sourceTypeBloc =
                                                    GetIt.instance.get<
                                                        CollectionConditionBloc>();
                                                    if (state.extra
                                                    is ConditionListDataItem) {
                                                      sourceTypeBloc
                                                          .selectedItem = state
                                                          .extra
                                                      as ConditionListDataItem;
                                                    }
                                                    return sourceTypeBloc;
                                                  },
                                                  child: ConditionListScreen(),
                                                ),
                                          ),

                                          //Owners list - while creating collection
                                          GoRoute(
                                            path: "owner",
                                            name: CollectionOwnerScreen.name,
                                            builder: (context, state) =>
                                                BlocProvider<
                                                    CollectionOwnerBloc>(
                                                  create: (context) {
                                                    final sourceTypeBloc = GetIt
                                                        .instance
                                                        .get<CollectionOwnerBloc>();
                                                    if (state.extra
                                                    is CollectionOwnerDataItems) {
                                                      sourceTypeBloc
                                                          .selectedItem = state
                                                          .extra
                                                      as CollectionOwnerDataItems;
                                                    }
                                                    return sourceTypeBloc;
                                                  },
                                                  child:
                                                  const CollectionOwnerScreen(),
                                                ),
                                          ),

                                          //Source list - while creating collection
                                          GoRoute(
                                              path: "collection-source",
                                              name: SourceMainScreen.name,
                                              builder: (context, state) =>
                                                  BlocProvider<SourceBloc>(
                                                    create: (context) {
                                                      final sourceTypeBloc =
                                                      GetIt.instance.get<
                                                          SourceBloc>();

                                                      var extraData = state
                                                          .extra
                                                      as List?; // Ensure 'state.extra' is cast to a List

                                                      if (extraData != null &&
                                                          extraData
                                                              .isNotEmpty) {
                                                        var firstObject =
                                                            extraData.first;

                                                        if (firstObject
                                                        is SourceDataItems) {
                                                          sourceTypeBloc
                                                              .selectedItem =
                                                              firstObject;
                                                        }

                                                        if (extraData.length >=
                                                            2) {
                                                          var secondObject =
                                                          extraData[1];
                                                          if (secondObject
                                                          is String) {
                                                            sourceTypeBloc
                                                                .title =
                                                                secondObject;
                                                          }
                                                        }
                                                      }
                                                      return sourceTypeBloc;
                                                    },
                                                    child: SourceMainScreen(),
                                                  ),
                                              routes: [
                                                GoRoute(
                                                  path:
                                                  "collection-source-entity",
                                                  name: SourceEntityScreen.name,
                                                  builder: (context, state) =>
                                                      BlocProvider<
                                                          SourceEntityBloc>(
                                                        create: (context) {
                                                          final sourceeEntityBloc =
                                                          GetIt.instance.get<
                                                              SourceEntityBloc>();

                                                          var extraData = state
                                                              .extra
                                                          as List?; // Ensure 'state.extra' is cast to a List

                                                          if (extraData != null &&
                                                              extraData
                                                                  .isNotEmpty) {
                                                            var firstObject =
                                                                extraData.first;

                                                            if (firstObject
                                                            is SourceEntityDataItems) {
                                                              sourceeEntityBloc
                                                                  .selectedItem =
                                                                  firstObject;
                                                            }

                                                            if (extraData.length >=
                                                                2) {
                                                              var secondObject =
                                                              extraData[1];
                                                              if (secondObject
                                                              is String) {
                                                                sourceeEntityBloc
                                                                    .title =
                                                                    secondObject;
                                                              }
                                                            }
                                                          }
                                                          return sourceeEntityBloc;
                                                        },
                                                        child: SourceEntityScreen(),
                                                      ),
                                                ),
                                                GoRoute(
                                                    path:
                                                    "collection-source-contact",
                                                    name: SourceContactScreen
                                                        .name,
                                                    builder: (context, state){
                                                      return BlocProvider<
                                                          SourceContactBloc>(
                                                        create: (context) {

                                                          final sourceeContactBloc =
                                                          GetIt.instance.get<
                                                              SourceContactBloc>();


                                                          var extraData = state
                                                              .extra
                                                          as List?; // Ensure 'state.extra' is cast to a List

                                                          if (extraData !=
                                                              null &&
                                                              extraData
                                                                  .isNotEmpty) {
                                                            var firstObject =
                                                                extraData
                                                                    .first;

                                                            if (firstObject
                                                            is SourceContactDataItems) {
                                                              sourceeContactBloc
                                                                  .selectedItem =
                                                                  firstObject;
                                                            }

                                                            if (extraData
                                                                .length >=
                                                                2) {
                                                              var secondObject =
                                                              extraData[
                                                              1];
                                                              if (secondObject
                                                              is String) {
                                                                sourceeContactBloc
                                                                    .title =
                                                                    secondObject;
                                                              }
                                                            }

                                                          }else{

                                                          }
                                                          return sourceeContactBloc;
                                                        },
                                                        child:
                                                        SourceContactScreen(),
                                                      );},
                                                    routes: [
                                                      GoRoute(
                                                        path:
                                                        "collection-source-contact-entity",
                                                        name:
                                                        SourceContactEntityScreen
                                                            .name,
                                                        builder: (context,
                                                            state) =>
                                                            BlocProvider<
                                                                SourceContactEntityBloc>(
                                                              create: (context) {
                                                                final sourceeContactEntityBloc =
                                                                GetIt.instance.get<
                                                                    SourceContactEntityBloc>();

                                                                // Check if state.extra contains the expected List<File>
                                                                var firstObject =
                                                                    (state.extra
                                                                    as List)
                                                                        .first;
                                                                if (firstObject
                                                                is String) {
                                                                  sourceeContactEntityBloc
                                                                      .selectedItem =
                                                                      firstObject ??
                                                                          "";
                                                                }
                                                                if ((state.extra
                                                                as List)
                                                                    .length >=
                                                                    2) {
                                                                  sourceeContactEntityBloc
                                                                      .isContact = ((state
                                                                      .extra
                                                                  as List)[
                                                                  1] as bool);
                                                                }

                                                                return sourceeContactEntityBloc;
                                                              },
                                                              child:
                                                              SourceContactEntityScreen(),
                                                            ),
                                                      ),
                                                    ]),
                                              ]),

                                          //Media list - while creating collection
                                          GoRoute(
                                              path: "collection-media",
                                              name: CollectionMediaScreen.name,
                                              builder: (context, state) =>
                                                  BlocProvider<
                                                      CollectionMediaBloc>(
                                                    create: (context) {
                                                      final mediaBloc =
                                                      GetIt.instance.get<
                                                          CollectionMediaBloc>();

                                                      // Check if state.extra contains the expected List<File>
                                                      if (state.extra is List) {
                                                        var extraList =
                                                        state.extra as List;

                                                        if (extraList
                                                            .isNotEmpty &&
                                                            extraList.first
                                                            is List<File>) {
                                                          mediaBloc
                                                              .selectedFiles =
                                                          extraList.first
                                                          as List<File>;
                                                        }

                                                        if (extraList.length >=
                                                            2 &&
                                                            extraList[1]
                                                            is int) {
                                                          mediaBloc.itemCount =
                                                          extraList[1]
                                                          as int;
                                                        }

                                                        if (extraList.length >=
                                                            3) {
                                                          mediaBloc
                                                              .organizationCollectionImages =
                                                          extraList[2];
                                                        }

                                                        if (extraList.length >=
                                                            4) {
                                                          mediaBloc.editItem =
                                                          extraList[3];
                                                        }
                                                      }
                                                      return mediaBloc;
                                                    },
                                                    child:
                                                    const CollectionMediaScreen(),
                                                  ),
                                              routes: [
                                                GoRoute(
                                                  path:
                                                  "collection-mediaDetail",
                                                  name:
                                                  CollectionMediaDetailScreen
                                                      .name,
                                                  builder: (context, state) =>
                                                      BlocProvider<
                                                          CollectionMediaDetailBloc>(
                                                        create: (context) {
                                                          final mediaBloc =
                                                          GetIt.instance.get<
                                                              CollectionMediaDetailBloc>();

                                                          // Check if state.extra contains the expected List<File>
                                                          var firstObject =
                                                              (state.extra as List)
                                                                  .first;
                                                          if (firstObject
                                                          is List<File>) {
                                                            mediaBloc
                                                                .selectedFiles =
                                                                firstObject;
                                                          }
                                                          if ((state.extra as List)
                                                              .length >=
                                                              2) {
                                                            mediaBloc
                                                                .organizationCollectionImages =
                                                            (state.extra
                                                            as List)[1];
                                                          }
                                                          if ((state.extra as List)
                                                              .length >=
                                                              3) {
                                                            mediaBloc.editItem =
                                                            (state.extra
                                                            as List)[2];
                                                          }
                                                          return mediaBloc;
                                                        },
                                                        child:
                                                        CollectionMediaDetailScreen(
                                                            showFile: (state
                                                                .extra
                                                            as List)[3]),
                                                      ),
                                                )
                                              ]),
                                          //three dimension list - while creating collection
                                          GoRoute(
                                              path:
                                              "collection-three-dimension",
                                              name:
                                              CollectionThreeDimensionScreen
                                                  .name,
                                              builder: (context, state) =>
                                                  BlocProvider<
                                                      CollectionThreeDimensionBloc>(
                                                    create: (context) {
                                                      final mediaBloc =
                                                      GetIt.instance.get<
                                                          CollectionThreeDimensionBloc>();
                                                      final extraData = state.extra;

                                                      if (extraData is List<dynamic>) {

                                                        // 0 -> localFiles
                                                        if (extraData.isNotEmpty && extraData[0] is List<File>) {
                                                          mediaBloc.selectedFiles = extraData[0] as List<File>;
                                                        }

                                                        // 1 -> currentorganizationCollectionImages
                                                        if (extraData.length > 1) {
                                                          mediaBloc.organizationCollectionImages = extraData[1];
                                                        }

                                                        // 2 -> orgObjects
                                                        if (extraData.length > 2) {
                                                          mediaBloc.threeDimensionCollection = extraData[2];
                                                        }

                                                        // 3 -> editItem
                                                        if (extraData.length > 3) {
                                                          mediaBloc.editItem = extraData[3];
                                                        }


                                                      }
                                                      return mediaBloc;
                                                    },
                                                    child:
                                                    const CollectionThreeDimensionScreen(),
                                                  ),
                                              routes: [
                                                GoRoute(
                                                  path:
                                                  "collection-three-dimension-detail",
                                                  name:
                                                  CollectionThreeDimensionDetailScreen
                                                      .name,
                                                  builder: (context, state) =>
                                                      BlocProvider<
                                                          CollectionThreeDimensionDetailBloc>(
                                                        create: (context) {
                                                          final threeDimensionDetail =
                                                          GetIt.instance.get<
                                                              CollectionThreeDimensionDetailBloc>();

                                                          // Check if state.extra contains the expected List<File>
                                                          var firstObject =
                                                              (state.extra as List)
                                                                  .first;
                                                          if (firstObject
                                                          is List<File>) {
                                                            threeDimensionDetail
                                                                .selectedFiles =
                                                                firstObject;
                                                          }
                                                          if ((state.extra as List)
                                                              .length >=
                                                              2) {
                                                            threeDimensionDetail
                                                                .organizationCollectionImages =
                                                            (state.extra
                                                            as List)[1];
                                                          }
                                                          if ((state.extra as List)
                                                              .length >=
                                                              3) {
                                                            threeDimensionDetail
                                                                .editItem =
                                                            (state.extra
                                                            as List)[2];
                                                          }
                                                          return threeDimensionDetail;
                                                        },
                                                        child:
                                                        CollectionThreeDimensionDetailScreen(
                                                            showFile: (state
                                                                .extra
                                                            as List)[3]),
                                                      ),
                                                ),
                                                GoRoute(
                                                    path:
                                                    "collection-create-three-dimension",
                                                    name:
                                                    CollectionCreateThreeDimensionScreen
                                                        .name,
                                                    builder: (context, state) =>
                                                        BlocProvider<
                                                            CollectionCreateThreeDimensionBloc>(
                                                          create: (context) {
                                                            final mediaBloc =
                                                            GetIt.instance.get<
                                                                CollectionCreateThreeDimensionBloc>();

                                                            // Check if state.extra contains the expected List<File>
                                                            var firstObject =
                                                                (state.extra
                                                                as List)
                                                                    .first;
                                                            if (firstObject
                                                            is List<File>) {
                                                              mediaBloc
                                                                  .selectedFiles =
                                                                  firstObject;
                                                            }
                                                            if ((state.extra
                                                            as List)
                                                                .length >=
                                                                2) {
                                                              mediaBloc
                                                                  .organizationCollectionImages =
                                                              (state.extra
                                                              as List)[1];
                                                            }

                                                            if ((state.extra
                                                            as List)
                                                                .length ==
                                                                3) {
                                                              mediaBloc
                                                                  .editItem =
                                                              (state.extra
                                                              as List)[2];
                                                            }
                                                            return mediaBloc;
                                                          },
                                                          child:
                                                          const CollectionCreateThreeDimensionScreen(),
                                                        ),
                                                    routes: const []),
                                                GoRoute(
                                                    path:
                                                    "collection-create-three-dimension-upload",
                                                    name:
                                                    CollectionCreateThreeDimensionReviewScreen
                                                        .name,
                                                    builder: (context, state) {
                                                      final String? taskId = state
                                                          .uri
                                                          .queryParameters[
                                                      'taskId'];
                                                      return BlocProvider<
                                                          CollectionCreateThreeDimensionBloc>(
                                                        create: (context) =>
                                                            GetIt.instance
                                                                .get(),
                                                        child:
                                                        CollectionCreateThreeDimensionReviewScreen(
                                                            taskId: taskId),
                                                      );
                                                    }),
                                              ]),

                                          //attachment list - while creating collection
                                          GoRoute(
                                              path: "collection-attachment",
                                              name: CollectionAttachmentScreen
                                                  .name,
                                              builder: (context, state) =>
                                                  BlocProvider<
                                                      CollectionAttachmentBloc>(
                                                    create: (context) {
                                                      final attachmentBloc =
                                                      GetIt.instance.get<
                                                          CollectionAttachmentBloc>();

                                                      // Check if state.extra contains the expected List<File>
                                                      var firstObject =
                                                          (state.extra as List)
                                                              .first;
                                                      if (firstObject
                                                      is List<File>) {
                                                        attachmentBloc
                                                            .selectedFiles =
                                                            firstObject;
                                                      }
                                                      if ((state.extra as List)
                                                          .length >=
                                                          2) {
                                                        attachmentBloc
                                                            .organizationCollectionDocuments =
                                                        (state.extra
                                                        as List)[1];
                                                      }
                                                      if ((state.extra as List)
                                                          .length ==
                                                          3) {
                                                        attachmentBloc
                                                            .editItem =
                                                        (state.extra
                                                        as List)[2];
                                                      }
                                                      return attachmentBloc;
                                                    },
                                                    child:
                                                    const CollectionAttachmentScreen(),
                                                  ),
                                              routes: [
                                                //attachment details - while creating collection
                                                GoRoute(
                                                  path:
                                                  "collection-attachmentDetail",
                                                  name:
                                                  CollectionAttachmentDetailScreen
                                                      .name,
                                                  builder: (context, state) =>
                                                      BlocProvider<
                                                          CollectionAttachmentBloc>(
                                                        create: (context) =>
                                                            GetIt.instance.get(),
                                                        child:
                                                        CollectionAttachmentDetailScreen(
                                                            showFile: state
                                                                .extra as File),
                                                      ),
                                                ),
                                              ]),

                                          GoRoute(
                                            path: "collection-parent-set",
                                            name: CollectionParentSetListScreen
                                                .name,
                                            builder: (context, state) =>
                                                BlocProvider<
                                                    CollectionParentSetBloc>(
                                                  create: (context) {
                                                    final parentSetBloc =
                                                    GetIt.instance.get<
                                                        CollectionParentSetBloc>();

                                                    // Check if state.extra contains the expected List<File>
                                                    if (state.extra
                                                    is ParentSetListDataItem) {
                                                      parentSetBloc
                                                          .selectedItem = state
                                                          .extra
                                                      as ParentSetListDataItem;
                                                    }
                                                    return parentSetBloc;
                                                  },
                                                  child:
                                                  CollectionParentSetListScreen(),
                                                ),
                                          ),
                                          GoRoute(
                                            path: "collection-item-type",
                                            name: CollectionItemTypeListScreen
                                                .name,
                                            builder: (context, state) =>
                                                BlocProvider<
                                                    CollectionItemTypeBloc>(
                                                  create: (context) {
                                                    final itemTypeBloc =
                                                    GetIt.instance.get<
                                                        CollectionItemTypeBloc>();

                                                    // Check if state.extra contains the expected List<File>
                                                    if (state.extra
                                                    is CollectionItemTypeListDataItem) {
                                                      itemTypeBloc
                                                          .selectedItem = state
                                                          .extra
                                                      as CollectionItemTypeListDataItem;
                                                    }
                                                    return itemTypeBloc;
                                                  },
                                                  child:
                                                  CollectionItemTypeListScreen(),
                                                ),
                                          ),
                                          GoRoute(
                                            path: "collection-barcode",
                                            name: CollectionBarcodeListScreen
                                                .name,
                                            builder: (context, state) =>
                                                BlocProvider<
                                                    CollectionBarcodeBloc>(
                                                  create: (context) {
                                                    final locationBloc =
                                                    GetIt.instance.get<
                                                        CollectionBarcodeBloc>();
                                                    // Check if state.extra contains the expected List<File>
                                                    if (state.extra
                                                    is CreateBarcodeData) {
                                                      locationBloc
                                                          .createBarcodeData =
                                                      state.extra
                                                      as CreateBarcodeData;
                                                    }
                                                    return locationBloc;
                                                  },
                                                  child:
                                                  CollectionBarcodeListScreen(),
                                                ),
                                          ),

                                          //Locations list - while creating collection
                                          GoRoute(
                                            path: "collection-location",
                                            name: LocationListScreen.name,
                                            builder: (context, state){
                                              return BlocProvider<LocationBloc>(
                                                create: (context) {
                                                  final locationBloc = GetIt
                                                      .instance
                                                      .get<LocationBloc>();

                                                  // Check if state.extra contains the expected List<File>
                                                  if (state.extra
                                                  is CollectionLocationItems) {
                                                    locationBloc
                                                        .selectedItem = state
                                                        .extra
                                                    as CollectionLocationItems;
                                                  }
                                                  return locationBloc;
                                                },
                                                child: LocationListScreen(),
                                              );},
                                          ),
                                          GoRoute(
                                            path: "movementHistory",
                                            name:
                                            CollectionMovementHistoryScreen
                                                .name,
                                            builder: (context, state) =>
                                                BlocProvider<
                                                    CollectionMovementHistoryBloc>(
                                                  create: (context) {
                                                    final movementHistoryBloc =
                                                    GetIt.instance.get<
                                                        CollectionMovementHistoryBloc>();
                                                    if (state.extra is List) {
                                                      movementHistoryBloc
                                                          .mainImage =
                                                      (state.extra as List)[0];
                                                      movementHistoryBloc
                                                          .collectionId =
                                                      (state.extra as List)[1];
                                                      movementHistoryBloc
                                                          .childCollectionId =
                                                      (state.extra as List)[2];

                                                      print("subcollection--->${movementHistoryBloc.collectionId} ---${movementHistoryBloc.childCollectionId}");
                                                    }
                                                    return movementHistoryBloc;
                                                  },
                                                  child:
                                                  const CollectionMovementHistoryScreen(),
                                                ),
                                          ),
                                          GoRoute(
                                              path: "moveThisItem",
                                              name: CollectionMoveThisItemScreen
                                                  .name,
                                              builder: (context, state) =>
                                                  BlocProvider<
                                                      CollectionMoveThisItemBloc>(
                                                    create: (context) {
                                                      final movementHistoryBloc =
                                                      GetIt.instance.get<
                                                          CollectionMoveThisItemBloc>();
                                                      if (state.extra is List &&
                                                          (state.extra as List)
                                                              .length >=
                                                              2) {
                                                        movementHistoryBloc
                                                            .selectedInOut =
                                                        (state.extra
                                                        as List)[0];
                                                        movementHistoryBloc
                                                            .selectedSource =
                                                        (state.extra
                                                        as List)[1];
                                                      }
                                                      return movementHistoryBloc;
                                                    },
                                                    child:
                                                    const CollectionMoveThisItemScreen(),
                                                  ),
                                              routes: [
                                                GoRoute(
                                                    path: "moveThisItemStatus",
                                                    name:
                                                    CollectionMoveThisItemBeingMovedScreen
                                                        .name,
                                                    builder: (context, state) =>
                                                        BlocProvider<
                                                            CollectionMoveThisItemBloc>(
                                                          create: (context) {
                                                            final movementHistoryBloc =
                                                            GetIt.instance.get<
                                                                CollectionMoveThisItemBloc>();
                                                            if (state.extra
                                                            is String) {
                                                              movementHistoryBloc
                                                                  .inOut =
                                                              state.extra
                                                              as String;
                                                            }
                                                            if (state.extra
                                                            is List &&
                                                                (state.extra
                                                                as List)
                                                                    .length >=
                                                                    2) {
                                                              movementHistoryBloc
                                                                  .selectedInOut =
                                                              (state.extra
                                                              as List)[0];
                                                              movementHistoryBloc
                                                                  .selectedSource =
                                                              (state.extra
                                                              as List)[1];
                                                            }
                                                            return movementHistoryBloc;
                                                          },
                                                          child:
                                                          const CollectionMoveThisItemBeingMovedScreen(),
                                                        ),
                                                    routes: [
                                                      GoRoute(
                                                        path: "moveThisSource",
                                                        name:
                                                        CollectionMoveThisItemSourceEntityScreen
                                                            .name,
                                                        builder: (context,
                                                            state) =>
                                                            BlocProvider<
                                                                CollectionMoveThisItemBloc>(
                                                              create: (context) {
                                                                final movementHistoryBloc =
                                                                GetIt.instance.get<
                                                                    CollectionMoveThisItemBloc>();
                                                                if (state.extra
                                                                is List &&
                                                                    (state.extra
                                                                    as List)
                                                                        .length >=
                                                                        2) {
                                                                  movementHistoryBloc
                                                                      .selectedInOut =
                                                                  (state.extra
                                                                  as List)[0];
                                                                  movementHistoryBloc
                                                                      .selectedSource =
                                                                  (state.extra
                                                                  as List)[1];
                                                                }
                                                                return movementHistoryBloc;
                                                              },
                                                              child:
                                                              CollectionMoveThisItemSourceEntityScreen(),
                                                            ),
                                                      ),
                                                      GoRoute(
                                                        path: "moveThisSourcePersonEntity",
                                                        name:
                                                        CollectionMoveThisItemSourcePersonEntityScreen
                                                            .name,
                                                        builder: (context,
                                                            state) =>
                                                            BlocProvider<
                                                                CollectionMoveThisItemBloc>(
                                                              create: (context) {
                                                                final movementHistoryBloc =
                                                                GetIt.instance.get<
                                                                    CollectionMoveThisItemBloc>();
                                                                if (state.extra
                                                                is List &&
                                                                    (state.extra
                                                                    as List)
                                                                        .length >=
                                                                        2) {
                                                                  movementHistoryBloc
                                                                      .selectedInOut =
                                                                  (state.extra
                                                                  as List)[0];
                                                                  movementHistoryBloc
                                                                      .selectedSource =
                                                                  (state.extra
                                                                  as List)[1];
                                                                }
                                                                return movementHistoryBloc;
                                                              },
                                                              child:
                                                              CollectionMoveThisItemSourcePersonEntityScreen(),
                                                            ),
                                                      ),
                                                    ]),


                                              ]),
                                          GoRoute(
                                            path: "VideoTrimmerScreen",
                                            name: TrimmerView.name,
                                            builder: (context, state) {
                                              final Map<String, dynamic> args =
                                              state.extra as Map<String, dynamic>;
                                              final File imageFile =
                                              args['videoFile'] as File;

                                               return TrimmerView(file:imageFile);
                                             },
                                           ),
                                         ]),
                                    GoRoute(
                                        path: "individual-collection-view",
                                        name: IndividualCollectionViewScreen.name,
                                        builder: (context, state) =>
                                            BlocProvider<IndividualCollectionViewBloc>(
                                              create: (context) {
                                                final collectionBloc = GetIt
                                                    .instance
                                                    .get<IndividualCollectionViewBloc>();

                                                // Check if the extra data is of type CollectionDataItems
                                                if (state.extra
                                                is CollectionItemData) {
                                                  collectionBloc.editItemData =
                                                  state.extra
                                                  as CollectionItemData;
                                                }

                                                // Check if the extra data is a List and has at least one element
                                                if (state.extra is List &&
                                                    (state.extra as List)
                                                        .isNotEmpty) {
                                                  var extraList =
                                                  state.extra as List;

                                                  // Extract the first item and check if it's a String
                                                  if (extraList[0] is String) {
                                                    collectionBloc
                                                        .nameController =
                                                    extraList[0] as String;
                                                  }

                                                  // Extract the second item if available and assign it
                                                  if (extraList.length >= 2 &&
                                                      extraList[1]
                                                      is CollectionItemTypeListDataItem) {
                                                    collectionBloc
                                                        .itemTypeSelectedItem =
                                                    extraList[1]
                                                    as CollectionItemTypeListDataItem;
                                                  }

                                                  // Extract the third item if available and assign it
                                                  if (extraList.length >= 3 &&
                                                      extraList[2] is int) {
                                                    collectionBloc.itemCount =
                                                    extraList[2] as int;
                                                  }

                                                  // Extract the fourth item if available and assign it
                                                  if (extraList.length >= 4 &&
                                                      extraList[3] is int) {
                                                    collectionBloc
                                                        .organizationCollectionId =
                                                    extraList[3] as int;
                                                  }
                                                  // Extract the fifth item if available and assign it
                                                  if (extraList.length >= 5 &&
                                                      extraList[4] is SubCollectionListDataItems) {
                                                    var subCollectionData =   extraList[4] as SubCollectionListDataItems;
                                                    for(int i=0;i<collectionBloc.itemCount;i++) {
                                                      print("ggg...  ${collectionBloc.itemCount}");
                                                      collectionBloc
                                                          .selectSubCollectionItem=subCollectionData;
                                                    }

                                                  }
                                                }
                                                return collectionBloc;
                                              },
                                              child:
                                              const IndividualCollectionViewScreen(),
                                            ),
                                    ),
                                   ]),
                             ]),
                       ]),
                  GoRoute(
                      path: "sites",
                      name: SiteItemScreen.name,
                      builder: (context, state) => BlocProvider<SiteItemBloc>(
                        create: (context) => GetIt.instance.get(),
                        child: const SiteItemScreen(),
                      ),
                      routes: [
                        GoRoute(
                            path: "site-duplicate",
                            name: SiteDuplicateContentIntendedViewScreen.name,
                            builder: (context, state) =>
                                BlocProvider<SiteDuplicateBloc>(
                                  create: (context) {
                                    String? siteId = state.uri.queryParameters['siteId'];
                                    final siteDuplicateBloc =
                                    GetIt.instance.get<SiteDuplicateBloc>();
                                    if (state.extra
                                    is List<Map<String, String>>) {
                                      siteDuplicateBloc.otherData = state.extra
                                      as List<Map<String, String>>;
                                    }
                                    return siteDuplicateBloc;
                                  },
                                  child:
                                  const SiteDuplicateContentIntendedViewScreen(),
                                ),
                            routes: [
                              GoRoute(
                                  path: "site-duplicate-LengthContent",
                                  name:
                                  SiteDuplicateLengthContentViewScreen.name,
                                  builder: (context, state) =>
                                      BlocProvider<SiteDuplicateBloc>(
                                        create: (context) {
                                          final siteDuplicateBloc = GetIt
                                              .instance
                                              .get<SiteDuplicateBloc>();
                                          if (state.extra
                                          is List<Map<String, String>>) {
                                            siteDuplicateBloc.otherData = state
                                                .extra
                                            as List<Map<String, String>>;
                                          }
                                          return siteDuplicateBloc;
                                        },
                                        child:
                                        const SiteDuplicateLengthContentViewScreen(),
                                      ),
                                  routes: [
                                    GoRoute(
                                      path: "site-duplicate-Language",
                                      name:
                                      SiteDuplicateLanguageViewScreen.name,
                                      builder: (context, state) =>
                                          BlocProvider<SiteDuplicateBloc>(
                                            create: (context) {
                                              final siteDuplicateBloc = GetIt
                                                  .instance
                                                  .get<SiteDuplicateBloc>();
                                              if (state.extra
                                              is List<Map<String, String>>) {
                                                siteDuplicateBloc.otherData = state
                                                    .extra
                                                as List<Map<String, String>>;
                                              }
                                              return siteDuplicateBloc;
                                            },
                                            child:
                                            const SiteDuplicateLanguageViewScreen(),
                                          ),
                                    ),
                                  ]),
                            ]),
                        //Site create
                        GoRoute(
                            path: "site-create",
                            name: SiteCreateViewScreen.name,
                            builder: (context, state) =>
                                BlocProvider<SiteCreateBloc>(
                                  create: (context) {
                                    final String?  siteId= state.uri.queryParameters['siteId'];
                                    final siteCreateBlocBloc =
                                    GetIt.instance.get<SiteCreateBloc>();
                                    if (state.extra is TmoSiteDataItems) {
                                      siteCreateBlocBloc.editSiteData =
                                      state.extra as TmoSiteDataItems;
                                    }
                                    siteCreateBlocBloc.siteId=int.parse(siteId??"0");
                                    return siteCreateBlocBloc;
                                  },
                                  child: const SiteCreateViewScreen(),
                                ),
                            routes: [
                              GoRoute(
                                path: "SiteRegionLevelScreen",
                                name: SiteRegionLevelScreen.name,
                                builder: (context, state) =>
                                    BlocProvider<SiteCreateBloc>(
                                      create: (context) {
                                        final siteSelectMediaBloc =
                                        GetIt.instance.get<SiteCreateBloc>();
                                        if (state.extra is String) {
                                          siteSelectMediaBloc.regionLevelStr =
                                          state.extra as String;
                                        }
                                        return siteSelectMediaBloc;
                                      },
                                      child: SiteRegionLevelScreen(),
                                    ),
                              ),
                              GoRoute(
                                path: "site-language-screen",
                                name: SiteLanguageScreen.name,
                                builder: (context, state) =>
                                    BlocProvider<SiteCreateBloc>(
                                      create: (context) {
                                        final siteSelectMediaBloc =
                                        GetIt.instance.get<SiteCreateBloc>();
                                        if (state.extra is String) {
                                          siteSelectMediaBloc.languageName =
                                          state.extra as String;
                                        }
                                        return siteSelectMediaBloc;
                                      },
                                      child: SiteLanguageScreen(),
                                    ),
                              ),
                              GoRoute(
                                path: "specific-users",
                                name: SpecificUserListScreen.name,
                                builder: (context, state) =>
                                    BlocProvider<SpecificUsersBloc>(
                                      create: (context) {
                                        final siteSelectMediaBloc =
                                        GetIt.instance.get<SpecificUsersBloc>();
                                        if (state.extra is List<SpecificUserData>) {
                                          siteSelectMediaBloc.selectedUser =
                                          state.extra as List<SpecificUserData>;

                                          print(
                                              " selected user  ${siteSelectMediaBloc.selectedUser.length}");
                                        }
                                        return siteSelectMediaBloc;
                                      },
                                      child: SpecificUserListScreen(),
                                    ),
                              ),
                              GoRoute(
                                  path: "site-select-media",
                                  name: SiteSelectMediaViewScreen.name,
                                  builder: (context, state) =>
                                      BlocProvider<SiteSelectMediaBloc>(
                                        create: (context) {
                                          final siteSelectMediaBloc = GetIt
                                              .instance
                                              .get<SiteSelectMediaBloc>();
                                          if (state.extra is CreateSiteParams) {
                                            siteSelectMediaBloc.paramsObj =
                                            state.extra as CreateSiteParams;
                                          }
                                          return siteSelectMediaBloc;
                                        },
                                        child:
                                        const SiteSelectMediaViewScreen(),
                                      ),
                                  routes: [
                                    GoRoute(
                                        path: "site-media-items",
                                        name: SiteMediaItemsViewScreen.name,
                                        builder: (context, state) =>
                                            BlocProvider<SiteMediaItemsBloc>(
                                              create: (context) {
                                                final siteMediaItemsBlocBloc =
                                                GetIt.instance.get<
                                                    SiteMediaItemsBloc>();
                                                if (state.extra
                                                is CreateSiteParams) {
                                                  siteMediaItemsBlocBloc
                                                      .paramsObj =
                                                  state.extra
                                                  as CreateSiteParams;
                                                }
                                                return siteMediaItemsBlocBloc;
                                              },
                                              child:
                                              const SiteMediaItemsViewScreen(),
                                            ),
                                        routes: [
                                          GoRoute(
                                              path: "site-edit-image-details",
                                              name:
                                              SiteEditImageDetailsViewScreen
                                                  .name,
                                              builder: (context, state) =>
                                                  BlocProvider<
                                                      SiteEditImageDetailsBloc>(
                                                    create: (context) {
                                                      final siteEditImageDetailsBlocBloc =
                                                      GetIt.instance.get<
                                                          SiteEditImageDetailsBloc>();
                                                      var firstObject =
                                                          (state.extra as List)
                                                              .first;
                                                      if (firstObject
                                                      is CreateSiteParams) {
                                                        siteEditImageDetailsBlocBloc
                                                            .paramsObj =
                                                            firstObject;
                                                        siteEditImageDetailsBlocBloc
                                                            .editImageIndex =
                                                        (state.extra
                                                        as List)[1];
                                                      }
                                                      return siteEditImageDetailsBlocBloc;
                                                    },
                                                    child:
                                                    const SiteEditImageDetailsViewScreen(),
                                                  ),
                                              routes: [
                                                GoRoute(
                                                    path: "site-select-audio",
                                                    name:
                                                    SiteSelectAudioViewScreen
                                                        .name,
                                                    builder: (context, state) =>
                                                        BlocProvider<
                                                            SiteSelectAudioBloc>(
                                                          create: (context) {
                                                            final siteSelectAudioBloc =
                                                            GetIt.instance.get<
                                                                SiteSelectAudioBloc>();
                                                            var firstObject =
                                                                (state.extra
                                                                as List)
                                                                    .first;
                                                            if (firstObject
                                                            is CreateSiteParams) {
                                                              siteSelectAudioBloc
                                                                  .paramsObj =
                                                                  firstObject;
                                                              siteSelectAudioBloc
                                                                  .editImageIndex =
                                                              (state.extra
                                                              as List)[1];
                                                            }
                                                            return siteSelectAudioBloc;
                                                          },
                                                          child:
                                                          const SiteSelectAudioViewScreen(),
                                                        ),
                                                    routes: const [])
                                              ]),
                                          GoRoute(
                                              path: "site-message",
                                              name: SiteMessageViewScreen.name,
                                              builder: (context, state) =>
                                                  BlocProvider<SiteMessageBloc>(
                                                    create: (context) {
                                                      final siteMessageBlocBloc =
                                                      GetIt.instance.get<
                                                          SiteMessageBloc>();
                                                      if (state.extra
                                                      is CreateSiteParams) {
                                                        siteMessageBlocBloc
                                                            .paramsObj = state
                                                            .extra
                                                        as CreateSiteParams;
                                                      }

                                                      return siteMessageBlocBloc;
                                                    },
                                                    child:
                                                    const SiteMessageViewScreen(),
                                                  ),
                                              routes: [
                                                GoRoute(
                                                    path: "site-create-review",
                                                    name: SiteReviewItemScreen
                                                        .name,
                                                    builder: (context, state) =>
                                                        BlocProvider<
                                                            SiteReviewItemBloc>(
                                                          create: (context) {
                                                            final siteReviewItemBloc =
                                                            GetIt.instance.get<
                                                                SiteReviewItemBloc>();
                                                            if (state.extra
                                                            is TmoSiteDataItems) {
                                                              siteReviewItemBloc
                                                                  .paramsObj = state
                                                                  .extra
                                                              as TmoSiteDataItems;
                                                            }

                                                            return siteReviewItemBloc;
                                                          },
                                                          child:
                                                          const SiteReviewItemScreen(),
                                                        ),
                                                    routes: const []),
                                                GoRoute(
                                                    path:
                                                    "site-map-preview-screen",
                                                    name: SiteMapPreviewsScreen
                                                        .name,
                                                    builder: (context, state) =>
                                                        BlocProvider<
                                                            SiteMapPreviewBloc>(
                                                          create: (context) {
                                                            final siteMessageBlocBloc =
                                                            GetIt.instance.get<
                                                                SiteMapPreviewBloc>();
                                                            if (state.extra
                                                            is TmoSiteDataItems) {
                                                              siteMessageBlocBloc
                                                                  .selectedItem = state
                                                                  .extra
                                                              as TmoSiteDataItems;
                                                            }
                                                            return siteMessageBlocBloc;
                                                          },
                                                          child:
                                                          const SiteMapPreviewsScreen(),
                                                        ),
                                                    routes: [
                                                      GoRoute(
                                                          path:
                                                          "create-site-preview",
                                                          name:
                                                          "CreateSitePreview",
                                                          builder:
                                                              (context, state) {
                                                            String? id = state
                                                                .uri
                                                                .queryParameters[
                                                            'id'];
                                                            // TmoSiteNearByItems data = TmoSiteNearByItems.fromJson(
                                                            //     json.decode(itemData!));
                                                            return BlocProvider<
                                                                SitePreviewBloc>(
                                                                create: (context) =>
                                                                    GetIt
                                                                        .instance
                                                                        .get(),
                                                                child:
                                                                SitePreviewDetails(
                                                                  id: int.parse(
                                                                      id!),
                                                                  fromExplorer:
                                                                  false,
                                                                ));
                                                          }),
                                                    ]),
                                              ])
                                        ])
                                  ])
                            ])
                      ]),
                ],
              ),
              GoRoute(
                  path: "/me",
                  name:  MeProfileScreen.name,
                  builder: (context, state) => BlocProvider<MeProfileBloc>(
                    create: (context) => GetIt.instance.get(),
                    child: MeProfileScreen(),
                  ),
                  routes: [
                    GoRoute(
                      path: "ChatSupportScreen",
                      name: ChatSupportScreen.name,
                      builder: (context, state) => const ChatSupportScreen(),
                    ),
                    GoRoute(
                        path: "profile",
                        name: ProfileScreen.name,
                        builder: (context, state) => BlocProvider<ProfileBloc>(
                          create: (context) => GetIt.instance.get(),
                          child: const ProfileScreen(),
                        ),
                        routes: [
                          GoRoute(
                              path: "EmailPassword",
                              name: EmailPasswordScreen.name,
                              builder: (context, state) {
                                final String? email =
                                state.uri.queryParameters['email'];
                                return BlocProvider<ProfileBloc>(
                                  create: (context) => GetIt.instance.get(),
                                  child: EmailPasswordScreen(email!),
                                );
                              }),
                          GoRoute(
                              path: "ChangePassword",
                              name: ChangePasswordScreen.name,
                              builder: (context, state) =>
                                  BlocProvider<ProfileBloc>(
                                    create: (context) => GetIt.instance.get(),
                                    child: const ChangePasswordScreen(),
                                  )),
                          GoRoute(
                              path: "PersonalInformation",
                              name: PersonalInformationScreen.name,
                              builder: (context, state) =>
                                  BlocProvider<ProfileBloc>(
                                    create: (context) => GetIt.instance.get(),
                                    child: const PersonalInformationScreen(),
                                  )),
                          GoRoute(
                              path: "ProfilePhotos",
                              name: ProfilePhotoScreen.name,
                              builder: (context, state) =>
                                  BlocProvider<ProfileBloc>(
                                    create: (context) => GetIt.instance.get(),
                                    child: ProfilePhotoScreen(),
                                  )),
                        ]),
                    GoRoute(
                        path: "profileSettings",
                        name: ProfileSettingScreen.name,
                        builder: (context, state) => BlocProvider<ProfileBloc>(
                          create: (context) =>
                              GetIt.instance.get<ProfileBloc>(),
                          child: const ProfileSettingScreen(),
                        ),
                        routes: [
                          GoRoute(
                              path: "distanceSetting",
                              name: DistanceSettingScreen.name,
                              builder: (context, state) => BlocProvider<ProfileBloc>(
                                create: (context) =>
                                    GetIt.instance.get<ProfileBloc>(),
                                child: const DistanceSettingScreen(),
                              )),
                        ]
                    ),
                    GoRoute(
                        path: "team-members",
                        name: TeamMembersScreen.name,
                        builder: (context, state) => BlocProvider<ProfileBloc>(
                          create: (context) =>
                              GetIt.instance.get<ProfileBloc>(),
                          child: const TeamMembersScreen(),
                        )),
                    GoRoute(
                      path: "PurchaseHistory",
                      name: PurchaseHistoryListScreen.name,
                      builder: (context, state) => BlocProvider<PurchaseHistoryBloc>(
                        create: (context) => GetIt.instance.get(),
                        child: const PurchaseHistoryListScreen(),
                      ),
                    ),
                    GoRoute(
                      path: "about",
                      name: AboutScreen.name,
                      builder: (context, state) => BlocProvider<ProfileBloc>(
                        create: (context) => GetIt.instance.get<ProfileBloc>(),
                        child: const AboutScreen(),
                      ),
                      routes: [
                        GoRoute(
                            path: "WebviewScreen",
                            name: WebViewScreen.name,
                            builder: (context, state) {
                              final String? policy = state.uri.queryParameters['policy'];
                              bool? isPrivacyPolicy = policy?.contains("policy");
                              return BlocProvider<ProfileBloc>(
                                create: (context) => GetIt.instance.get(),
                                child: WebViewScreen(
                                    isPrivacyPolicy: isPrivacyPolicy ?? false),
                              );
                            }),

  GoRoute(
  path: "version",
  name: VersionScreen.name,
  builder: (context, state) => BlocProvider<VersionBloc>(
  create: (context) => GetIt.instance.get<VersionBloc>(),
  child: const VersionScreen(),
  )),
                      ],
                    ),
                  ]),
            ],
          ),
        ],
      ),

      GoRoute(
          path: "/direction/:lat/:lng",
          name: DirectionsScreen.name,
          builder: (context, state) {
            // String index = state.uri.queryParameters['id'].toString();
            return BlocProvider<DirectionScreenBloc>(
              create: (context) => GetIt.instance.get(),
              child: DirectionsScreen(
                items: state.extra as TmoSiteNearByItems,
                lat: state.pathParameters["lat"].toString(),
                lng: state.pathParameters["lng"].toString(),
              ),
            );
          }),
    ],
  );
}
