import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:tmo_institution/core/constant/images.dart';
import 'package:tmo_institution/features/dashboard/presentation/bloc/bottom_navigation_bloc.dart';
import 'package:tmo_institution/features/explore/presentation/bloc/explore_bloc.dart';
import 'package:tmo_institution/features/explore/presentation/pages/explore_screen.dart';
import 'package:tmo_institution/features/organization/presentation/pages/organization_screen.dart';
import 'package:tmo_institution/features/signin/presentation/pages/signin_screen.dart';
import '../../../../core/extension/color_code_extension.dart';
import '../../../../core/util/show_snackbar.dart';
import '../../../me_profile/presentation/pages/me_profile_screen.dart';

class DashboardScreen extends StatefulWidget {
  final StatefulNavigationShell navigationShell;

  const DashboardScreen({super.key, required this.navigationShell});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  void _goBranch(int index) {
    final isLoginSuccess = context.read<BottomNavigationBloc>().isLoginUser;
    final routes = isLoginSuccess
        ? [ExploreScreen.name, OrganizationScreen.name, MeProfileScreen.name]
        : [ExploreScreen.name, SignInScreen.name];

    // Always use branch index 0 since there's only one StatefulShellBranch
    widget.navigationShell.goBranch(
      0,
      initialLocation: index == widget.navigationShell.currentIndex,
    );
    context.goNamed(routes[index]);
  }

  @override
  void initState() {
    super.initState();
    context.read<BottomNavigationBloc>().isPageCollectionAddEdit = false;
    context.read<BottomNavigationBloc>().add(CheckUserLoginEvent());
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        final currentIndex = (context.read<BottomNavigationBloc>().state is OnTabClick)
            ? (context.read<BottomNavigationBloc>().state as OnTabClick).selected
            : 0;

        if (currentIndex != 0) {
          context.read<BottomNavigationBloc>().add(OnTabClickEvent(0));
          return false;
        }
        else {
          final shouldExit = await showExitAppConfirmationPopUp(context);
          print("In Explore site $shouldExit");
          return shouldExit;
        }
      },
      child: BlocConsumer<BottomNavigationBloc, BottomNavigationState>(
        listener: (context, state) {
          if (state is AfterLoginState || state is UserLoginSuccessState) {
            context.read<BottomNavigationBloc>().isLoginUser = true;
            _goBranch(0);
          } else if (state is AfterLogOutState || state is DashboardUserLoggedFail) {
            context.read<BottomNavigationBloc>().isLoginUser = false;
            _goBranch(0);
            // showSnackBar(context, "You have been logged out");
          } else if (state is OnTabClick) {
            _goBranch(state.selected);
          } else if (state is ChangeLanguageSuccessState) {
            // Handle language change if needed
          }
        },
        builder: (context, state) {
          final isLoginSuccess = context.read<BottomNavigationBloc>().isLoginUser;
          final selectedIndex = state is OnTabClick ? state.selected : 0;

          return Scaffold(
            body: widget.navigationShell,
            bottomNavigationBar: BottomNavigationBar(
              currentIndex: selectedIndex,
              onTap: (index) {
               if (context.read<BottomNavigationBloc>().isPageCollectionAddEdit) {
                  if (index != selectedIndex) {
                    EditBackPopUp(context, () {
                      context.read<BottomNavigationBloc>().isPageCollectionAddEdit = false;
                      context.read<BottomNavigationBloc>().add(OnTabClickEvent(index));
                    });
                  }
                } else {
                  context.read<BottomNavigationBloc>().isPageCollectionAddEdit = false;
                 context.read<BottomNavigationBloc>().add(OnTabClickEvent(index));
                }
              },
              items: isLoginSuccess
                  ? [
                BottomNavigationBarItem(
                  icon: SvgPicture.asset(
                    kExploreIcon,
                    color: selectedIndex == 0
                        ? Theme.of(context).bottomNavigationBarTheme.selectedItemColor
                        : HexColor.fromHex("#A0A0A0"),
                    semanticsLabel: 'Explore',
                  ),
                  label: "share".tr(),
                ),
                BottomNavigationBarItem(
                  icon: SvgPicture.asset(
                    kHomeIcon,
                    color: selectedIndex == 1
                        ? Theme.of(context).bottomNavigationBarTheme.selectedItemColor
                        : HexColor.fromHex("#A0A0A0"),
                    semanticsLabel: 'Home',
                  ),
                  label: "organization".tr(),
                ),
                BottomNavigationBarItem(
                  icon: SvgPicture.asset(
                    kMeIcon,
                    color: selectedIndex == 2
                        ? Theme.of(context).bottomNavigationBarTheme.selectedItemColor
                        : HexColor.fromHex("#A0A0A0"),
                    semanticsLabel: 'Me',
                  ),
                  label: "me".tr(),
                ),
              ]
                  : [
                BottomNavigationBarItem(
                  icon: SvgPicture.asset(
                    kExploreIcon,
                    color: selectedIndex == 0
                        ? Theme.of(context).bottomNavigationBarTheme.selectedItemColor
                        : HexColor.fromHex("#A0A0A0"),
                    semanticsLabel: 'Explore',
                  ),
                  label: "share".tr(),
                ),
                BottomNavigationBarItem(
                  icon: SvgPicture.asset(
                    kMeIcon,
                    color: selectedIndex == 1
                        ? Theme.of(context).bottomNavigationBarTheme.selectedItemColor
                        : HexColor.fromHex("#A0A0A0"),
                    semanticsLabel: 'SignIn',
                  ),
                  label: "sign_in".tr(),
                ),
              ],
              // items: _buildNavigationItems(isLoginSuccess, selectedIndex),
            ),
          );
        },
      ),
    );
  }
  List<BottomNavigationBarItem> _buildNavigationItems(bool isLoginSuccess, int selectedIndex) {
    if (isLoginSuccess) {
      return [
        BottomNavigationBarItem(
          icon: _buildIcon(kExploreIcon, 0, selectedIndex),
          label: "share".tr(),
        ),
        BottomNavigationBarItem(
          icon: _buildIcon(kHomeIcon, 1, selectedIndex),
          label: "organization".tr(),
        ),
        BottomNavigationBarItem(
          icon: _buildIcon(kMeIcon, 2, selectedIndex),
          label: "me".tr(),
        ),
      ];
    } else {
      return [
        BottomNavigationBarItem(
          icon: _buildIcon(kExploreIcon, 0, selectedIndex),
          label: "share".tr(),
        ),
        BottomNavigationBarItem(
          icon: _buildIcon(kMeIcon, 1, selectedIndex),
          label: "sign_in".tr(),
        ),
      ];
    }
  }

  showExitAppConfirmationPopUp(BuildContext context) {
    return showCupertinoDialog(
      context: context,
      builder: (ctx) => CupertinoAlertDialog(
        title: Text('exit_app'.tr()),
        content: Text('Do_you_want_to_exit_the_app'.tr()),
        actions: [
          CupertinoDialogAction(
            textStyle: Theme.of(context).textTheme.titleSmall?.copyWith(
              color: Colors.blue,
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
            child: Text('dialog_btn_cancel'.tr()),
            onPressed: () => Navigator.of(ctx).pop(false),
          ),
          CupertinoDialogAction(
            textStyle: Theme.of(context).textTheme.titleSmall?.copyWith(
              color: Colors.red,
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
            child: Text('exit'.tr()),
            onPressed: () => Navigator.of(ctx).pop(true),
          ),
        ],
      ),
    );
  }
  Widget _buildIcon(String asset, int index, int selectedIndex) {
    return SvgPicture.asset(
      asset,
      color: selectedIndex == index
          ? Theme.of(context).bottomNavigationBarTheme.selectedItemColor
          : HexColor.fromHex("#A0A0A0"),
      semanticsLabel: asset.split('/').last.split('.').first,
    );
  }
}