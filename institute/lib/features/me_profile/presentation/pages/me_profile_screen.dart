import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:tmo_institution/core/extension/number_extension.dart';
import 'package:tmo_institution/features/me_profile/presentation/bloc/me_profile_bloc.dart';
import 'package:tmo_institution/features/profile/presentation/pages/ChatSupportScreen.dart';
import 'package:tmo_institution/features/profile/presentation/pages/about_screen.dart';
import 'package:tmo_institution/features/profile/presentation/pages/profile_screen.dart';
import 'package:tmo_institution/features/profile/presentation/pages/profile_setting_screen.dart';
import 'package:tmo_institution/features/profile/presentation/pages/team_members_screen.dart';
import 'package:tmo_institution/features/purachase_history/presentation/pages/purchase_history_list_screen.dart';
import 'package:tmo_institution/widgets/tab_bar_section_header.dart';
import 'package:tmo_institution/widgets/tab_bar_section_tile.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/services/user_session_service.dart';
import '../../../../core/util/show_snackbar.dart';
import '../../../dashboard/presentation/bloc/bottom_navigation_bloc.dart';
import '../../../outdoor_immersive_content/presentation/pages/outdoor_immersive_content_screen.dart';
import '../../../sites/site_edit_image_details/presentation/widgets/street_view_dialog.dart';

class MeProfileScreen extends StatefulWidget {
  static const String name = "MeProfile";
  const MeProfileScreen({super.key});

  @override
  State<MeProfileScreen> createState() => _MeProfileScreenState();
}

class _MeProfileScreenState extends State<MeProfileScreen> {
  String name = "";
  String profileImageUrl = "";
  String bannerImageUrl = "";
  final UserSessionService _userSessionService=GetIt.instance.get<UserSessionService>();

  @override
  void initState() {
    super.initState();
    name=_userSessionService.organisationMemberName??"";
    profileImageUrl=_userSessionService.organisationProfileImage??"";
    bannerImageUrl=_userSessionService.organisationBannerImage??"";
    if(name.isEmpty){
      context.read<MeProfileBloc>().add(GetOrganizationDataEvent());
    }
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(canPop:false,
            onPopInvokedWithResult: (didPop, result)  {
      if(!didPop) {
        context.read<BottomNavigationBloc>().add(OnTabClickEvent(0));
      }
    }, child: BlocConsumer<MeProfileBloc, MeProfileState>(
          buildWhen: (previous, current){
            return current is GetProfileDataState;
          },
        builder: (context, state) {
          return mainUi(context);
        }, listener: (context, state) {
      EasyLoading.dismiss();
      if (state is MeProfileLoading) {
        //  EasyLoading.show(status: "Loading...");
      }else        if (state is GetProfileDataState) {
        name = "${state.details.organisationDetail?.firstName} ${state.details.organisationDetail?.lastName}";
        profileImageUrl = state.details.organisationDetail?.profileImage ?? "";
        bannerImageUrl = state.details.organisationDetail?.bannerImage ?? "";
        _userSessionService.profileSettings=state.details.userProfileSettings;
        _userSessionService.organisationBannerImage=bannerImageUrl;
        _userSessionService.organisationProfileImage=profileImageUrl;
        _userSessionService.organisationMemberName=name;
        print("distance ---->${_userSessionService.profileSettings?.distanceSettings}");
        setIsRegional(state.details.organisationDetail?.organizationType?.isRegional ?? false);
      }
      else if (state is MeProfileFail) {
        try {
          if (state.failure is ExceptionFailure) {
            showSnackBar(context, state.failure.props.first.toString());
            //EasyLoading.showError(state.failure.props.first.toString());
          } else if (state.failure is NetworkFailure) {
            showSnackBarNoInternet(context);

          } else if (state.failure is CacheFailure) {
            print(" CacheFailure no token");
          }
        } catch (e) {
          print("Exception no token");
        }
      }
    }));
  }


  Widget mainUi(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).appBarTheme.backgroundColor,
      body: NestedScrollView(
        physics: const NeverScrollableScrollPhysics(),
        floatHeaderSlivers: false,
        headerSliverBuilder: (BuildContext context, bool innerBoxIsScrolled) {

          return [  SliverAppBar(
            expandedHeight: 180,
            backgroundColor: Theme.of(context).appBarTheme.backgroundColor,
            automaticallyImplyLeading: false,
            primary: false,
            flexibleSpace: MediaQuery.removePadding(
              context: context,
              removeTop: true,
              child: profileHeader(context),
            ),
          ),];
        },
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
          // profileHeader(context),
            TabBarSectionHeader(title: "label_me".tr()),
            TabBarSectionTile(
              text: "label_profile".tr(),
              onTap: (value) async {
                context.pushNamed(ProfileScreen.name).then((onValue) {
                  context.read<MeProfileBloc>().add(GetOrganizationDataEvent());
                });
              },
            ),
            4.heightBox,
            TabBarSectionTile(
              text: "label_personal_settings".tr(),
              onTap: (value) {
                context.pushNamed(ProfileSettingScreen.name);
              },
            ),
            4.heightBox,
            TabBarSectionTile(
              text: "label_team_members".tr(),
              onTap: (value) async {
                context.pushNamed(TeamMembersScreen.name);
              },
            ),

            4.heightBox,
            TabBarSectionTile(
              text: "purchase_history".tr(),
              onTap: (value) async {
                context.pushNamed(PurchaseHistoryListScreen.name);
              },
            ),
            4.heightBox,
            TabBarSectionTile(
              text: "label_about".tr(),
              onTap: (value) async {
                context.pushNamed(AboutScreen.name);
              },
            ),
         //   TabBarSectionHeader(title: "Support".tr()),
            // TabBarSectionTile(
            //   text: "AI Chat Support".tr(),
            //   onTap: (value) async {
            //     context.pushNamed(ChatSupportScreen.name);
            //   },
            // ),
          ],
        ),
      ),
    );
  }

  Widget profileHeader(context) {
    return
      Container(
        alignment: Alignment.center,
        height: 180, // Adjust the height as needed
        decoration: BoxDecoration(
          image: DecorationImage(
            image: bannerImageUrl.isNotEmpty
                ? NetworkImage(bannerImageUrl)
                : const AssetImage(
                    'assets/other_images/temp.png'), // Replace with your background image
            fit: BoxFit.cover,
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.only(top: 25),
          child: Row(
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20.0),
                child: SizedBox(
                  height: 60,
                  width: 60,
                  child: Container(
                    padding: const EdgeInsets.all(2), // Border width
                    decoration: const BoxDecoration(
                      color: Colors.white, // Border color
                      shape: BoxShape.circle,
                    ),
                    child: CircleAvatar(
                      backgroundImage: profileImageUrl.isNotEmpty
                          ? NetworkImage(profileImageUrl)
                          : const AssetImage(
                              'assets/profile/profile_picture.png'), // Replace with your profile image
                    ),
                  ),
                ),
              ),
              Expanded(
                child: Center(
                  child: Text(
                    name,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: Colors.white,
                          fontWeight: FontWeight.w700,
                          fontSize: 22,
                          shadows: [
                            Shadow(
                              offset: const Offset(1.0, 1.0),
                              blurRadius: 3.0,
                              color: Colors.black.withOpacity(0.6),
                            ),
                          ],
                        ),
                  ),
                ),
              ),
              const SizedBox(width: 80),
              // Add some padding on the right to balance the layout
            ],
          ),
        ),
      );

  }

  void setIsRegional(bool isRegional) {
    GetIt.instance<UserSessionService>().isRegional = isRegional;
    GetIt.instance<UserSessionService>().organisationProfileImage = profileImageUrl;
    GetIt.instance<UserSessionService>().organisationBannerImage = bannerImageUrl;
    GetIt.instance<UserSessionService>().organisationMemberName = name;
  }
}
