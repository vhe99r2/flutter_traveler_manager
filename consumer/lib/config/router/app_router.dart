import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:tmo/core/services/services_locator.dart';
import 'package:tmo/featuers/add_traveler_connection/presentation/bloc/add_traveler_connection_bloc.dart';
import 'package:tmo/featuers/add_traveler_connection/presentation/pages/travelers_add_connection.dart';
import 'package:tmo/featuers/confirmOtp/presentation/bloc/confirm_otp_bloc.dart';
import 'package:tmo/featuers/dashboard/presentation/bloc/bottom_navigation_bloc.dart';
import 'package:tmo/featuers/dashboard/presentation/pages/dashboard_screen.dart';
import 'package:tmo/featuers/direction/presentation/bloc/direction_screen_bloc.dart';
import 'package:tmo/featuers/direction/presentation/pages/directions_outdoor_screen.dart';
import 'package:tmo/featuers/direction/presentation/pages/directions_screen.dart';
import 'package:tmo/featuers/email_verification/presentation/bloc/email_verification_bloc.dart';
import 'package:tmo/featuers/email_verification/presentation/pages/email_verification_screen.dart';
import 'package:tmo/featuers/explore/data/models/tmo_site_near_by_items.dart';
import 'package:tmo/featuers/explore/presentation/bloc/explore_bloc.dart';
import 'package:tmo/featuers/explore/presentation/pages/explore_screen.dart';
import 'package:tmo/featuers/favorites/presentation/bloc/favourites_bloc.dart';
import 'package:tmo/featuers/favorites/presentation/pages/favourites_screen.dart';
import 'package:tmo/featuers/forgotPassword/presentation/bloc/forget_password_bloc.dart';
import 'package:tmo/featuers/forgotPassword/presentation/pages/forget_password_screen.dart';
import 'package:tmo/featuers/home_Invitations/presentation/bloc/home_invitations_bloc.dart';
import 'package:tmo/featuers/home_Invitations/presentation/pages/home_invitations.dart';
import 'package:tmo/featuers/home_my_travels/presentation/bloc/home_my_travels_bloc.dart';
import 'package:tmo/featuers/home_my_travels/presentation/pages/home_my_travels.dart';
import 'package:tmo/featuers/indoor_immersive_content/presentation/bloc/indoor_immersive_bloc.dart';
import 'package:tmo/featuers/indoor_immersive_content/presentation/pages/indoor_immersive_content_screen.dart';
import 'package:tmo/featuers/me_profile/presentation/bloc/me_profile_bloc.dart';
import 'package:tmo/featuers/organization/presentation/bloc/organization_bloc.dart';
import 'package:tmo/featuers/organization/presentation/pages/consume_home_screen.dart';
import 'package:tmo/featuers/me_profile/presentation/pages/me_profile_screen.dart';
import 'package:tmo/featuers/notification_list/presentation/pages/notification_list_screen.dart';
import 'package:tmo/featuers/organizationView/organization_detail/presentation/bloc/organization_detail_bloc.dart';
import 'package:tmo/featuers/organizationView/organization_detail/presentation/pages/organization_detail.dart';
import 'package:tmo/featuers/organizationView/organizations_add_item/presentation/pages/organizations_add_item.dart';
import 'package:tmo/featuers/organizationView/organizations_item/data/models/organizations_user/OrganizationsItemDataItems.dart';
import 'package:tmo/featuers/organizationView/organizations_item/presentation/pages/organizations_item.dart';
import 'package:tmo/featuers/outdoorSitePreview/presentation/bloc/outdoor_site_preview_bloc.dart';
import 'package:tmo/featuers/outdoorSitePreview/presentation/pages/outdoor_site_preview_details.dart';
import 'package:tmo/featuers/personal_setting/presentation/bloc/personal_setting_bloc.dart';
import 'package:tmo/featuers/personal_setting/presentation/pages/distance_setting_screen.dart';
import 'package:tmo/featuers/personal_setting/presentation/pages/location_setting_screen.dart';
import 'package:tmo/featuers/personal_setting/presentation/pages/notification_setting_screen.dart';
import 'package:tmo/featuers/personal_setting/presentation/pages/personal_setting_screen.dart';
import 'package:tmo/featuers/profile/presentation/bloc/profile_bloc.dart';
import 'package:tmo/featuers/profile/presentation/pages/about_screen.dart';
import 'package:tmo/featuers/profile/presentation/pages/change_password_screen.dart';
import 'package:tmo/featuers/profile/presentation/pages/email_password_screen.dart';
import 'package:tmo/featuers/profile/presentation/pages/personal_information_screen.dart';
import 'package:tmo/featuers/profile/presentation/pages/profile_photo_screen.dart';
import 'package:tmo/featuers/profile/presentation/pages/profile_screen.dart';
import 'package:tmo/featuers/profile/presentation/pages/profile_setting_screen.dart';
import 'package:tmo/featuers/profile/presentation/pages/WebViewScreen.dart';
import 'package:tmo/featuers/profile/presentation/pages/profile_summary_screen.dart';
import 'package:tmo/featuers/purachase_history/presentation/pages/purchase_history_list_screen.dart';
import 'package:tmo/featuers/qr_code_scanner/domain/entities/Scan_data.dart';
import 'package:tmo/featuers/qr_code_scanner/presentation/bloc/qr_code_scanner_bloc.dart';
import 'package:tmo/featuers/qr_code_scanner/presentation/pages/qr_code_scanner.dart';
import 'package:tmo/featuers/qr_code_scanner/presentation/pages/qr_code_scanner_button.dart';
import 'package:tmo/featuers/qr_code_scanner/presentation/pages/qrcode_scan_site_preview_details.dart';
import 'package:tmo/featuers/resetPassword/presentation/bloc/reset_password_bloc.dart';
import 'package:tmo/featuers/resetPassword/presentation/pages/reset_password_screen.dart';
import 'package:tmo/featuers/saved_item/data/models/SavePhotoItems.dart';
import 'package:tmo/featuers/saved_item/presentation/bloc/save_photo_bloc.dart';
import 'package:tmo/featuers/saved_item/presentation/pages/save_photo_screen.dart';
import 'package:tmo/featuers/signin/presentation/bloc/signin_bloc.dart';
import 'package:tmo/featuers/signin/presentation/pages/signin_screen.dart';
import 'package:tmo/featuers/signup/presentation/bloc/signup_bloc.dart';
import 'package:tmo/featuers/signup/presentation/pages/signup_screen.dart';
import 'package:tmo/featuers/siteMapPreview/presentation/bloc/site_map_preview_bloc.dart';
import 'package:tmo/featuers/siteMapPreview/presentation/pages/site_map_preview_screen.dart';
import 'package:tmo/featuers/sitePreview/data/models/OrganizationTmoSitePhoto.dart';
import 'package:tmo/featuers/sitePreview/data/models/SiteDetailData.dart';
import 'package:tmo/featuers/sitePreview/presentation/bloc/site_preview_bloc.dart';
import 'package:tmo/featuers/sitePreview/presentation/pages/site_preview_details.dart';
import 'package:tmo/featuers/sitePreview/presentation/pages/site_single_page_preview_details.dart';
import 'package:tmo/featuers/siteVisited/presentation/bloc/visited_bloc.dart';
import 'package:tmo/featuers/siteVisited/presentation/pages/site_visited_screen.dart';
import 'package:tmo/featuers/splash/splash_screen.dart';
import 'package:tmo/featuers/traveler_user_detail/presentation/pages/traveler_user_detail_screen.dart';
import 'package:tmo/featuers/travelers_item/presentation/bloc/travelers_item_bloc.dart';
import 'package:tmo/featuers/travelers_item/presentation/pages/travelers_item.dart';
import 'package:tmo/featuers/verifyOtp/presentation/bloc/verify_otp_bloc.dart';
import 'package:tmo/featuers/verifyOtp/presentation/pages/verify_otp_screen.dart';


import '../../featuers/car_animation/presentation/bloc/car_animation_bloc.dart';
import '../../featuers/car_animation/presentation/pages/car_animation_screen.dart';
import '../../featuers/confirmOtp/presentation/pages/confrim_otp_screen.dart';
import '../../featuers/notification_list/presentation/bloc/notification_list_bloc.dart';
import '../../featuers/organizationView/organizations_add_item/presentation/bloc/organizations_add_Item_bloc.dart';
import '../../featuers/organizationView/organizations_item/presentation/bloc/organizations_Item_bloc.dart';
import '../../featuers/outdoor_immersive_content/presentation/bloc/outdoor_immersive_content_bloc.dart';
import '../../featuers/outdoor_immersive_content/presentation/pages/outdoor_immersive_content_screen.dart';
import '../../featuers/purachase_history/presentation/bloc/purchase_history_bloc.dart';
import '../../featuers/save_photo_immersive_content/presentation/bloc/save_photo_immersive_content_bloc.dart';
import '../../featuers/save_photo_immersive_content/presentation/pages/save_photo_immersive_content_screen.dart';
import '../../featuers/siteMapPreview/data/models/site_preview_response.dart';
import '../../featuers/traveler_user_detail/presentation/bloc/traveler_user_detail_bloc.dart';

class AppRouter {
  AppRouter._();

  static String initial = "/explore";

  static final _rootNavigatorKey = GlobalKey<NavigatorState>();

  static final GoRouter router = GoRouter(
    initialLocation: initial,
    debugLogDiagnostics: true,
    navigatorKey: _rootNavigatorKey,
    routes: [
      GoRoute(
        path: "/",
        builder: (context, state) => const SplashScreen(),
      ),
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) =>
            BlocProvider<BottomNavigationBloc>.value(
          value: GetIt.instance.get<BottomNavigationBloc>(),
          child: DashboardScreen(navigationShell: navigationShell),
        ),
        branches: [
          // Branch 0 (Explore)
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: "/explore",
                name: ExploreScreen.name,
                builder: (context, state) => BlocProvider<ExploreBloc>(
                  create: (context) => GetIt.instance.get(),
                  child: const ExploreScreen(),
                ),
                routes: [
                  GoRoute(
                    parentNavigatorKey: _rootNavigatorKey,
                    path: "siteSinglePagePreviewDetails",
                    name: SiteSinglePagePreviewDetails.name,
                    pageBuilder: (context, state) {
                      final String? id = state.uri.queryParameters['id'];
                      final String? ticketId =
                          state.uri.queryParameters['ticketId'];

                      return MaterialPage(
                        fullscreenDialog: true,
                        // 👈 makes it full-screen dialog
                        child: BlocProvider<SitePreviewBloc>(
                          create: (context) =>
                              GetIt.instance.get<SitePreviewBloc>(),
                          child: SiteSinglePagePreviewDetails(
                            id: int.parse(id!),
                            ticketId:
                                ticketId != null ? int.parse(ticketId) : 0,
                          ),
                        ),
                      );
                    },
                  ),

                  GoRoute(
                    path: "sitepreview",
                    name: SitePreviewDetails.name,
                    builder: (context, state) {
                      String? id = state.uri.queryParameters['id'];
                      String? ticketId = state.uri.queryParameters['ticketId'];
                      print("site id is $id");
                      return BlocProvider<SitePreviewBloc>(
                        create: (context) => GetIt.instance.get(),
                        child: SitePreviewDetails(
                            id: int.parse(id!),
                            ticketId:
                                ticketId != null ? int.parse(ticketId) : 0),
                      );
                    },
                    routes: [
                      GoRoute(
                        path: "QRCodeScannerButtonScreen",
                        name: QRCodeScannerButtonScreen.name,
                        builder: (context, state) =>
                            BlocProvider<QRCodeScannerBloc>(
                          create: (context) {
                            final qRCodeScannerBloc =
                                GetIt.instance.get<QRCodeScannerBloc>();
                            if (state.extra is TmoSiteNearByItems) {
                              qRCodeScannerBloc.editItem =
                                  state.extra as TmoSiteNearByItems;
                            }
                            return qRCodeScannerBloc;
                          },
                          child: const QRCodeScannerButtonScreen(),
                        ),
                        routes: [
                          GoRoute(
                            path: "QRCodeScannerScreen",
                            name: QRCodeScannerScreen.name,
                            builder: (context, state) =>
                                BlocProvider<QRCodeScannerBloc>(
                              create: (context) {
                                final qRCodeScannerBloc =
                                    GetIt.instance.get<QRCodeScannerBloc>();
                                if (state.extra is TmoSiteNearByItems) {
                                  qRCodeScannerBloc.editItem =
                                      state.extra as TmoSiteNearByItems;
                                }
                                return qRCodeScannerBloc;
                              },
                              child: const QRCodeScannerScreen(),
                            ),
                            routes: [
                              GoRoute(
                                path: "ScanSitePhotoDetail",
                                name: QrcodeScanSitePreviewDetails.name,
                                builder: (context, state) =>
                                    BlocProvider<QRCodeScannerBloc>(
                                  create: (context) {
                                    final qRCodeScannerBloc =
                                        GetIt.instance.get<QRCodeScannerBloc>();
                                    if (state.extra is ScanData) {
                                      qRCodeScannerBloc.scanData =
                                          state.extra as ScanData;
                                    }
                                    return qRCodeScannerBloc;
                                  },
                                  child: const QrcodeScanSitePreviewDetails(),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),
                  GoRoute(
                    path: "outdoorsitepreview",
                    name: OutdoorSitePreviewDetails.name,
                    builder: (context, state) {
                      String? id = state.uri.queryParameters['index'];
                      return BlocProvider<OutdoorSitePreviewBloc>(
                        create: (context) {
                          final collectionBloc =
                              GetIt.instance.get<OutdoorSitePreviewBloc>();
                          if (state.extra is SiteDetailData) {
                            collectionBloc.selectedItem =
                                state.extra as SiteDetailData;
                          }
                          return collectionBloc;
                        },
                        child: OutdoorSitePreviewDetails(
                            index: int.parse(id!), fromExplorer: false),
                      );
                    },
                  ),
                  GoRoute(
                    path: '/outdoorImmersiveContent',
                    name: OutdoorImmersiveContentScreen.name,
                    builder: (context, state) {
                      return BlocProvider(
                        create: (context) {
                          final immersiveBloc =
                              GetIt.instance.get<OutdoorImmersiveContentBloc>();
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
                    path: "directionOutdoor/:lat/:lng/:index",
                    name: DirectionsOutdoorScreen.name,
                    builder: (context, state) {
                      return BlocProvider<DirectionScreenBloc>(
                        create: (context) => GetIt.instance.get(),
                        child: DirectionsOutdoorScreen(
                          items: state.extra as SiteDetailData,
                          currentLat: state.pathParameters["lat"].toString(),
                          currentLng: state.pathParameters["lng"].toString(),
                          comingIndex:
                              int.parse(state.pathParameters['index'] ?? "0"),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ],
          ),
          // Branch 1 (Home/SignIn)
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: "/consumer-home",
                name: ConsumerHomeScreen.name,
                builder: (context, state) => BlocProvider<OrganizationBloc>(
                  create: (context) => GetIt.instance.get(),
                  child: ConsumerHomeScreen(),
                ),
                routes: [
                  GoRoute(
                    path: "favourites_screen",
                    name: FavoritesScreen.name,
                    builder: (context, state) => BlocProvider<FavouritesBloc>(
                      create: (context) => GetIt.instance.get(),
                      child: const FavoritesScreen(),
                    ),
                  ),
                  GoRoute(
                    path: "home_my_travels",
                    name: HomeMyTravelsScreen.name,
                    builder: (context, state) =>
                        BlocProvider<HomeMyTravelsBloc>(
                      create: (context) => GetIt.instance.get(),
                      child: const HomeMyTravelsScreen(),
                    ),
                  ),
                  GoRoute(
                    path: "save_photo_screen",
                    name: SavePhotoScreen.name,
                    builder: (context, state) => BlocProvider<SavePhotoBloc>(
                      create: (context) => GetIt.instance.get(),
                      child: const SavePhotoScreen(),
                    ),
                  ),
                  GoRoute(
                    path: "site_visited",
                    name: SiteVisitedScreen.name,
                    builder: (context, state) => BlocProvider<VisitedBloc>(
                      create: (context) => GetIt.instance.get(),
                      child: const SiteVisitedScreen(),
                    ),
                  ),
                  GoRoute(
                    path: "TravelersItem",
                    name: TravelersItemScreen.name,
                    builder: (context, state) =>
                        BlocProvider<TravelersItemBloc>(
                      create: (context) => GetIt.instance.get(),
                      child: const TravelersItemScreen(),
                    ),
                    routes: [
                      GoRoute(
                        path: "TravelersAddConnection",
                        name: TravelersAddConnectionScreen.name,
                        builder: (context, state) =>
                            BlocProvider<AddTravelerConnectionBloc>(
                          create: (context) => GetIt.instance.get(),
                          child: const TravelersAddConnectionScreen(),
                        ),
                      ),
                      GoRoute(
                          path: "TravelerUserDetail",
                          name: TravelerUserDetailScreen.name,
                          builder: (context, state) {
                            final String? userId =
                                state.uri.queryParameters['userId'];
                            return BlocProvider<TravelerUserDetailBloc>(
                              create: (context) => GetIt.instance.get(),
                              child: TravelerUserDetailScreen(userId: userId),
                            );
                          }),
                    ],
                  ),
                  GoRoute(
                    path: "OrganizationItem",
                    name: OrganizationsItemScreen.name,
                    builder: (context, state) =>
                        BlocProvider<OrganizationsItemBloc>(
                      create: (context) => GetIt.instance.get(),
                      child: const OrganizationsItemScreen(),
                    ),
                    routes: [
                      GoRoute(
                        path: "OrganizationAddItem",
                        name: OrganizationsAddItemScreen.name,
                        builder: (context, state) =>
                            BlocProvider<OrganizationsAddItemBloc>(
                          create: (context) => GetIt.instance.get(),
                          child: const OrganizationsAddItemScreen(),
                        ),
                        routes: [
                          GoRoute(
                            path: "OrganizationDetailScreen",
                            name: OrganizationDetailScreen.name,
                            builder: (context, state) =>
                                BlocProvider<OrganizationDetailBloc>(
                              create: (context) {
                                final organizationDetailBloc = GetIt.instance
                                    .get<OrganizationDetailBloc>();
                                if (state.extra is OrganizationsItemDataItem) {
                                  organizationDetailBloc.organizationsitem =
                                      state.extra as OrganizationsItemDataItem;
                                }
                                return organizationDetailBloc;
                              },
                              child: const OrganizationDetailScreen(),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  GoRoute(
                    path: "HomeInvitations",
                    name: HomeInvitationsScreen.name,
                    builder: (context, state) =>
                        BlocProvider<HomeInvitationsBloc>(
                      create: (context) => GetIt.instance.get(),
                      child: const HomeInvitationsScreen(),
                    ),
                  ),
                  GoRoute(
                    path: "NotificationListScreen",
                    name: NotificationListScreen.name,
                    builder: (context, state) =>
                        BlocProvider<NotificationListBloc>(
                          create: (context) => GetIt.instance.get(),
                          child: const NotificationListScreen(),
                        ),
                  ),
                ],
              ),
            ],
          ),
          // Branch 2 (SignIn)
          StatefulShellBranch(
            routes: [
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
                    path: "email-verification",
                    name: EmailVerificationScreen.name,
                    builder: (context, state) {
                      final String? email = state.uri.queryParameters['email'];
                      return BlocProvider<EmailVerificationBloc>(
                        create: (context) => GetIt.instance.get(),
                        child: EmailVerificationScreen(emailId: email!),
                      );
                    },
                  ),
                  GoRoute(
                    path: "verifyotp",
                    name: VerifyOtpScreen.name,
                    builder: (context, state) {
                      final String? email = state.uri.queryParameters['email'];
                      final String? password =
                          state.uri.queryParameters['password'];
                      // final String? isFromSignUpPageStr = state.uri.queryParameters['isFromSignUpPage'];
                      // final bool isFromSignUpPage = isFromSignUpPageStr?.toLowerCase() == 'true';
                      bool _parseBool(String? value) {
                        if (value == null) return false;
                        return value.toLowerCase() == 'true';
                      }

                      final bool isFromSignUpPage = _parseBool(
                          state.uri.queryParameters['isFromSignUpPage']);

                      return BlocProvider<VerifyOtpBloc>(
                        create: (context) => GetIt.instance.get(),
                        child: VerifyOtpScreen(
                          email: email!,
                          password: password!,
                          isFRomSignUpPage: _parseBool(
                              state.uri.queryParameters['isFromSignUpPage']),
                        ),
                      );
                    },
                  ),
                  GoRoute(
                    path: "confirm-otp",
                    name: ConfirmOtpScreen.name,
                    builder: (context, state) {
                      final String? email = state.uri.queryParameters['email'];
                      return BlocProvider<ConfirmOtpBloc>(
                        create: (context) => GetIt.instance.get(),
                        child: ConfirmOtpScreen(email: email!),
                      );
                    },
                  ),
                  GoRoute(
                    path: "confirm-reset",
                    name: ResetPasswordScreen.name,
                    builder: (context, state) {
                      final String? email = state.uri.queryParameters['email'];
                      final String? otp = state.uri.queryParameters['otp'];
                      return BlocProvider<ResetPasswordBloc>(
                        create: (context) => GetIt.instance.get(),
                        child: ResetPasswordScreen(email: email!, otp: otp!),
                      );
                    },
                  ),
                ],
              ),
            ],
          ),
          // Branch 3 (Me)
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: "/me",
                name: MeProfileScreen.name,
                builder: (context, state) => BlocProvider<MeProfileBloc>(
                  create: (context) => GetIt.instance.get(),
                  child: MeProfileScreen(),
                ),
                routes: [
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
                        },
                      ),
                      GoRoute(
                        path: "ChangePassword",
                        name: ChangePasswordScreen.name,
                        builder: (context, state) => BlocProvider<ProfileBloc>(
                          create: (context) => GetIt.instance.get(),
                          child: const ChangePasswordScreen(),
                        ),
                      ),
                      GoRoute(
                        path: "PersonalInformation",
                        name: PersonalInformationScreen.name,
                        builder: (context, state) => BlocProvider<ProfileBloc>(
                          create: (context) => GetIt.instance.get(),
                          child: const PersonalInformationScreen(),
                        ),
                      ),
                      GoRoute(
                        path: "ProfilePhotos",
                        name: ProfilePhotoScreen.name,
                        builder: (context, state) {
                          final String? userName =
                              state.uri.queryParameters['userName'];
                          return BlocProvider<ProfileBloc>(
                            create: (context) => GetIt.instance.get(),
                            child: ProfilePhotoScreen(userName!),
                          );
                        },
                      ),
                    ],
                  ),
                  GoRoute(
                    path: "profileSummary",
                    name: ProfileSummaryScreen.name,
                    builder: (context, state) => BlocProvider<ProfileBloc>(
                      create: (context) => GetIt.instance.get(),
                      child: const ProfileSummaryScreen(),
                    ),
                  ),
                  GoRoute(
                    path: "profileSettings",
                    name: ProfileSettingScreen.name,
                    builder: (context, state) => BlocProvider<ProfileBloc>(
                      create: (context) => GetIt.instance.get(),
                      child: const ProfileSettingScreen(),
                    ),
                  ),
                ],
              ),
              GoRoute(
                path: "/setting",
                name: PersonalSettingScreen.name,
                builder: (context, state) => BlocProvider<PersonalSettingBloc>(
                  create: (context) => GetIt.instance.get(),
                  child: const PersonalSettingScreen(),
                ),
                routes: [
                  GoRoute(
                    path: "DistanceSetting",
                    name: DistanceSettingScreen.name,
                    builder: (context, state) =>
                        BlocProvider<PersonalSettingBloc>(
                      create: (context) => GetIt.instance.get(),
                      child: const DistanceSettingScreen(),
                    ),
                  ),
                  GoRoute(
                    path: "LocationSetting",
                    name: LocationSettingScreen.name,
                    builder: (context, state) =>
                        BlocProvider<PersonalSettingBloc>(
                      create: (context) => GetIt.instance.get(),
                      child: const LocationSettingScreen(),
                    ),
                  ),
                  GoRoute(
                    path: "NotificationSetting",
                    name: NotificationSettingScreen.name,
                    builder: (context, state) =>
                        BlocProvider<PersonalSettingBloc>(
                      create: (context) => GetIt.instance.get(),
                      child: const NotificationSettingScreen(),
                    ),
                  ),
                  GoRoute(
                    path: "PurchaseHistory",
                    name: PurchaseHistoryListScreen.name,
                    builder: (context, state) =>
                        BlocProvider<PurchaseHistoryBloc>(
                      create: (context) => GetIt.instance.get(),
                      child: const PurchaseHistoryListScreen(),
                    ),
                  ),
                ],
              ),
              GoRoute(
                path: "/about",
                name: AboutScreen.name,
                builder: (context, state) => BlocProvider<ProfileBloc>(
                  create: (context) => GetIt.instance.get(),
                  child: const AboutScreen(),
                ),
                routes: [
                  GoRoute(
                    path: "WebviewScreen",
                    name: WebViewScreen.name,
                    builder: (context, state) {
                      final String? policy =
                          state.uri.queryParameters['policy'];
                      bool isPrivacyPolicy =
                          policy?.contains("policy") ?? false;
                      return BlocProvider<ProfileBloc>(
                        create: (context) => GetIt.instance.get(),
                        child: WebViewScreen(isPrivacyPolicy: isPrivacyPolicy),
                      );
                    },
                  ),
                ],
              ),
              GoRoute(
                path: "/carAnimation",
                name: CarAnimationScreen.name,
                builder: (context, state) => BlocProvider<CarAnimationBloc>(
                  create: (context) => GetIt.instance.get(),
                  child: CarAnimationScreen(),
                ),
              )
            ],
          ),
        ],
      ),
      GoRoute(
        path: "/direction/:lat/:lng",
        name: DirectionsScreen.name,
        builder: (context, state) {
          return BlocProvider<DirectionScreenBloc>(
            create: (context) => GetIt.instance.get(),
            child: DirectionsScreen(
              items: state.extra as TmoSiteNearByItems,
              lat: state.pathParameters["lat"].toString(),
              lng: state.pathParameters["lng"].toString(),
            ),
          );
        },
      ),

      // GoRoute(
      //   path: "site/preview/:siteId/:ticketId",
      //   parentNavigatorKey: _shellNavigatorKey,
      //   name: "sitePreviewDeepLink",
      //   builder: (context, state) {
      //     String? siteId = state.pathParameters['siteId'];
      //     String? ticketId = state.pathParameters['ticketId'];
      //     return BlocProvider(
      //       create: (context) => sl<SiteMapPreviewBloc>(),
      //       child: SiteMapPreviewsScreen(siteId: siteId, ticketId: ticketId),
      //     );
      //   },
      // ),
      GoRoute(
        path: "siteMapPreview",
        name: "sitePreviewDeepLink",
        builder: (context, state) {
          String? siteId = state.uri.queryParameters['siteId'];
          String? ticketId = state.uri.queryParameters['ticketId'];
          SitePreviewResponse? sitePreviewResponse =
              state.extra as SitePreviewResponse?;
          return BlocProvider(
            create: (context) => sl<SiteMapPreviewBloc>(),
            child: SiteMapPreviewsScreen(
              siteId: siteId,
              ticketId: ticketId,
              sitePreviewResponse: sitePreviewResponse,
            ),
          );
        },
      ),
      GoRoute(
        path: "/site/preview/:siteId/:ticketId/:source/:userType",
        redirect: (context, state) {
          print("Notification Data---${state.extra}");
          print(
              " deeplinkData---${state.pathParameters['siteId']}&ticketId=${state.pathParameters['ticketId']}");
          // Redirect to the explore screen with the deep link parameters as query parameters
          return '/explore?siteId=${state.pathParameters['siteId']}&ticketId=${state.pathParameters['ticketId']}&source=${state.pathParameters['source']}&userType=${state.pathParameters['userType']}';
        },
      ),
      GoRoute(
        path: "/site/preview/:siteId/:ticketId/:source",
        redirect: (context, state) {
          print("Notification Data---${state.extra}");
          print(
              " deeplinkData---${state.pathParameters['siteId']}&ticketId=${state.pathParameters['ticketId']}");
          // Redirect to the explore screen with the deep link parameters as query parameters
          return '/explore?siteId=${state.pathParameters['siteId']}&ticketId=${state.pathParameters['ticketId']}&source=${state.pathParameters['source']}';
        },
      ),
      GoRoute(
        path: "/site/preview/:siteId",
        redirect: (context, state) {
          print("Notification Data---${state.extra}");
          print(
              " deeplinkData---${state.pathParameters['siteId']}}");
          // Redirect to the explore screen with the deep link parameters as query parameters
          return '/explore?siteId=${state.pathParameters['siteId']}&ticketId=0}';
        },
      ),

      GoRoute(
        path: '/indoorImmersiveContent',
        name: IndoorImmersiveContentScreen.name,
        builder: (context, state) {
          return BlocProvider(
            create: (context) {
              final immersiveBloc = GetIt.instance.get<IndoorImmersiveBloc>();
              immersiveBloc.photoAlbumName =
                  state.uri.queryParameters['photoAlbumName'] ?? "";
              if (state.extra is SiteDetailData) {
                immersiveBloc.siteDetailData = state.extra as SiteDetailData;
                immersiveBloc.photoData = immersiveBloc
                    .siteDetailData?.organizationTmoSitePhoto?.first;
              }
              return immersiveBloc;
            },
            child: IndoorImmersiveContentScreen(
                state.uri.queryParameters['photoAlbumName']),
          );
        },
      ),
      GoRoute(
        path: '/savePhotoImmersiveContent',
        name: SavePhotoImmersiveContentScreen.name,
        builder: (context, state) {
          return BlocProvider(
            create: (context) {
              final immersiveBloc =
                  GetIt.instance.get<SavePhotoImmersiveContentBloc>();
              if (state.extra is SavePhotoItems) {
                immersiveBloc.savePhotoItems = state.extra as SavePhotoItems;
              }
              return immersiveBloc;
            },
            child: const SavePhotoImmersiveContentScreen(),
          );
        },
      ),
    ],
  );
}
