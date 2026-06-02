import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:go_router/go_router.dart';
import 'package:tmo/core/extension/number_extension.dart';
import 'package:tmo/featuers/favorites/presentation/pages/favourites_screen.dart';
import 'package:tmo/featuers/home_Invitations/presentation/pages/home_invitations.dart';
import 'package:tmo/featuers/home_my_travels/presentation/pages/home_my_travels.dart';
import 'package:tmo/featuers/organizationView/organization_detail/presentation/pages/organization_detail.dart';
import 'package:tmo/featuers/organizationView/organizations_item/presentation/pages/organizations_item.dart';
import 'package:tmo/featuers/siteVisited/presentation/pages/site_visited_screen.dart';
import 'package:tmo/featuers/travelers_item/presentation/pages/travelers_item.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/util/show_snackbar.dart';
import '../../../../widgets/profile_sliver_app_bar.dart';
import '../../../../widgets/tab_bar_section_header.dart';
import '../../../../widgets/tab_bar_section_tile.dart';
import '../../../dashboard/presentation/bloc/bottom_navigation_bloc.dart';
import '../../../notification_list/presentation/pages/notification_list_screen.dart';
import '../../../saved_item/presentation/pages/save_photo_screen.dart';
import '../bloc/organization_bloc.dart';

class ConsumerHomeScreen extends StatefulWidget {
  static const String name = "ConsumerHome";

  @override
  State<ConsumerHomeScreen> createState() => _ConsumerHomeScreenState();
}

class _ConsumerHomeScreenState extends State<ConsumerHomeScreen>  {
  var headerArray = ["home".tr(), "connect".tr()];
  var organizationArray = [
    // ["favorites".tr(), "my_travels".tr(), "vault".tr()],
    ["my_travels".tr(), "vault".tr()],
    ["travelers".tr(), "organizations".tr(), "invitations".tr()]
  ];
  String name = "";
  String profileImageUrl = "";
  String bannerImageUrl = "";
  int notificationCount = 0;


  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (context.read<BottomNavigationBloc>().isLoginSuccess) {
        context.read<OrganizationBloc>().add(GetUserProfileDataEvent());
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    // Check for refresh if flagged in BottomNavigationBloc
    final bottomNavBloc = context.read<BottomNavigationBloc>();
    if (bottomNavBloc.isUpdateProfileHomeRefresh && bottomNavBloc.isLoginSuccess) {
      bottomNavBloc.isUpdateProfileHomeRefresh = false;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) {
          context.read<OrganizationBloc>().add(GetUserProfileDataEvent());
        }
      });
    }

    return WillPopScope(child: BlocConsumer<OrganizationBloc, OrganizationState>(
        builder: (context, state) {
         
          return Scaffold(
            backgroundColor: Theme.of(context).appBarTheme.backgroundColor,
            body: NestedScrollView(
              floatHeaderSlivers: false,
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
                    TabBarSectionHeader(title: "home".tr()),
                    TabBarSectionTile(
                      notificationCount: 0,
                      text: "my_travels".tr(),
                      onTap: (_) => context.pushNamed(HomeMyTravelsScreen.name),
                    ),
                    4.heightBox,

                    TabBarSectionTile(
                      notificationCount: 0,
                      text: "vault".tr(),
                      onTap: (_) => context.pushNamed(SavePhotoScreen.name),
                    ),
                    4.heightBox,

                    TabBarSectionHeader(title: "connect".tr()),
                    TabBarSectionTile(
                      notificationCount: 0,
                      text: "travelers".tr(),
                      onTap: (_) => context.pushNamed(TravelersItemScreen.name),
                    ),
                    4.heightBox,

                    TabBarSectionTile(
                      text: "organizations".tr(),
                      notificationCount: 0,
                      onTap: (_) => context.pushNamed(OrganizationsItemScreen.name),

                    ),
                    4.heightBox,
                    TabBarSectionTile(
                      notificationCount: 0,
                      text: "invitations".tr(),
                      onTap: (_) => context.pushNamed(HomeInvitationsScreen.name),
                    ),

                    4.heightBox,
                    TabBarSectionTile(
                      notificationCount: notificationCount,
                      text: "txt_notifications".tr(),
                      onTap: (_){
                        setState(() {
                          notificationCount=0;
                        });
                        context.read<BottomNavigationBloc>().isUpdateProfileHomeRefresh=true;
                        context.read<BottomNavigationBloc>().add(UpdateNotificationCountEvent(0));
                        context.pushNamed(NotificationListScreen.name);
                      }
                    ),

                  ],

                ),
              ),
            ),
          );
        }, listener: (context, state) {
      EasyLoading.dismiss();
      if (state is OrganizationStateLoading) {
        EasyLoading.show(status: 'Loading...');
      } else if (state is GetUserProfileDataSuccessState) {
        name = "${state.details.userInfo?.consumerDetails?.firstName} ${state.details.userInfo?.consumerDetails?.lastName}";
            profileImageUrl = state.details.userInfo?.consumerDetails?.profileImage ?? "";
            bannerImageUrl = state.details.userInfo?.consumerDetails?.bannerImage ?? "";
            notificationCount=state.details.userInfo?.unreadNotificationsCount ?? 0;
            context.read<BottomNavigationBloc>().add(UpdateNotificationCountEvent(notificationCount));
      } else if (state is OrganizationDataFail) {
        if (state.failure is ExceptionFailure) {
          showSnackBar(context, state.failure.props.first.toString());
        } else if (state.failure is NetworkFailure) {
          showSnackBar(context, "No Internet Available, Please check your internet connection");
        } else if (state.failure is CacheFailure) {
          showSnackBar(context, "${state.failure.props.first}");
        }
      }
    }), onWillPop: () async {
      context.read<BottomNavigationBloc>().add(OnTabClickEvent(0));
      return false;
    });
  }

}
