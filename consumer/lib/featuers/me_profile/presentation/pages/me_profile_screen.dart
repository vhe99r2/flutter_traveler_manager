import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:go_router/go_router.dart';
import 'package:tmo/core/constant/strings.dart';
import 'package:tmo/featuers/car_animation/presentation/pages/car_animation_screen.dart';
import 'package:tmo/featuers/personal_setting/presentation/pages/personal_setting_screen.dart';
import 'package:tmo/featuers/profile/presentation/pages/profile_summary_screen.dart';
import 'package:tmo/featuers/purachase_history/presentation/pages/purchase_history_list_screen.dart';

import '../../../../core/constant/colors.dart';
import '../../../../core/constant/images.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/extension/number_extension.dart';
import '../../../../core/util/show_snackbar.dart';
import '../../../../widgets/profile_sliver_app_bar.dart';
import '../../../../widgets/tab_bar_section_header.dart';
import '../../../../widgets/tab_bar_section_tile.dart';
import '../../../dashboard/presentation/bloc/bottom_navigation_bloc.dart';
import '../../../profile/presentation/pages/about_screen.dart';
import '../../../profile/presentation/pages/profile_screen.dart';
import '../../../signin/presentation/pages/signin_screen.dart';
import '../bloc/me_profile_bloc.dart';

class MeProfileScreen extends StatefulWidget {
  static const String name = "MeProfile";


  @override
  State<MeProfileScreen> createState() => _MeProfileScreenState();
}

class _MeProfileScreenState extends State<MeProfileScreen> {
  String name = "";
  String profileImageUrl = "";
  String bannerImageUrl = "";

  @override
  void initState() {
    super.initState();
   // context.read<MeProfileBloc>().add(GetUserProfileDataEvent());
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (context.read<BottomNavigationBloc>().isLoginSuccess) {
        context.read<MeProfileBloc>().add(GetUserProfileDataEvent());
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    // Watch locale changes
    context.locale;

    // Check for refresh if flagged in BottomNavigationBloc
    final bottomNavBloc = context.read<BottomNavigationBloc>();
    if (bottomNavBloc.isUpdateProfileMeRefresh && bottomNavBloc.isLoginSuccess) {
      bottomNavBloc.isUpdateProfileMeRefresh = false;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) {
          context.read<MeProfileBloc>().add(GetUserProfileDataEvent());
        }
      });
    }

    var headerArray = ["button_nav_tab_me", "other"];

    var meProfileArray = [
      ["label_header_profile","profile_summary", "personal_settings","purchase_history"],
      ["about"]
    ];

    return WillPopScope(child: BlocConsumer<MeProfileBloc, MeProfileState>(
        builder: (context, state) {
          return Scaffold(
            backgroundColor: Theme.of(context).appBarTheme.backgroundColor,
           // floatingActionButton: FloatingActionButton(onPressed: () {
           //   context.pushNamed(CarAnimationScreen.name);
           // },
           //   child: const Icon(Icons.edit),),
            body: NestedScrollView(
              headerSliverBuilder: (BuildContext context, bool innerBoxIsScrolled) {
                return <Widget>[
                  ProfileSliverAppBar(
                    name: name,
                    profileImageUrl: profileImageUrl,
                    bannerImageUrl: bannerImageUrl,
                    expandedHeight: 150,
                  ),
                ];
              },
              body: SingleChildScrollView(
                child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      TabBarSectionHeader(
                          title: "button_nav_tab_me".tr()),
                      TabBarSectionTile(
                        notificationCount: 0,
                        text: "label_header_profile".tr(),
                        onTap: (_) => context.pushNamed(ProfileScreen.name),
                      ),
                      4.heightBox,
                      TabBarSectionTile(
                        notificationCount: 0,
                        text: "profile_summary".tr(),
                        onTap: (_) => context.pushNamed(ProfileSummaryScreen.name),
                      ),
                      4.heightBox,
                      TabBarSectionTile(
                        notificationCount: 0,
                        text: "personal_settings".tr(),
                        onTap: (_) => context.pushNamed(PersonalSettingScreen.name),
                      ),
                      4.heightBox,
                      TabBarSectionTile(
                        notificationCount: 0,
                        text: "purchase_history".tr(),
                        onTap: (_) => context.pushNamed(PurchaseHistoryListScreen.name),
                      ),
                      4.heightBox,
                      TabBarSectionHeader(title: "other".tr()),

                      TabBarSectionTile(
                        notificationCount: 0,
                        text: "about".tr(),
                        onTap: (_) => context.pushNamed(AboutScreen.name),
                      ),
                    ],
                  )
              ),
            ),
          );
        }, listener: (context, state) {
      EasyLoading.dismiss();
      if (state is MeProfileLoading) {
        EasyLoading.show(status: 'Loading...');
      }
      else if (state is GetOrganizationDataState) {
        name = "${state.details.consumerDetails?.firstName} ${state.details.consumerDetails?.lastName}";
      } else if (state is GetUserProfileDataSuccessState) {
        userInfo = state.details.userInfo;
        name = "${state.details.userInfo?.consumerDetails?.firstName} ${state.details.userInfo?.consumerDetails?.lastName}";
        profileImageUrl = state.details.userInfo?.consumerDetails?.profileImage ?? "";
        bannerImageUrl = state.details.userInfo?.consumerDetails?.bannerImage ?? "";
      }
      else if (state is MeProfileFail) {
        if (state.failure is ExceptionFailure) {
          showSnackBar(context, state.failure.props.first.toString());
        } else if (state.failure is NetworkFailure) {
          showSnackBarNoInternet(context);
        } else if (state.failure is CacheFailure) {}
      }
    }), onWillPop: () async {
      context.read<BottomNavigationBloc>().add(OnTabClickEvent(0));
      return false;
    });
  }

}
