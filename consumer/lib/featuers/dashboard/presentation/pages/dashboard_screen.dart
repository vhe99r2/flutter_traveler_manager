import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:flutter_svg/svg.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:tmo/core/constant/images.dart';
import 'package:tmo/core/extension/color_code_extension.dart';
import 'package:tmo/featuers/explore/presentation/bloc/explore_bloc.dart';
import 'package:tmo/featuers/organization/presentation/bloc/organization_bloc.dart' as org_bloc;
import '../../../../core/services/notification_click_service.dart';
import '../bloc/bottom_navigation_bloc.dart';

class DashboardScreen extends StatefulWidget {
  final StatefulNavigationShell navigationShell;

  const DashboardScreen({super.key, required this.navigationShell});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen>  with WidgetsBindingObserver{
  bool locationPermission = true;
  bool isLoginSuccess = false;
  bool resetSignInBranch = false;
  int selectedIndex = 0;
  int notificationCount=0;
  void _goBranch(int uiIndex) {
    int branchIndex = 0;
    if (isLoginSuccess) {
      if (uiIndex == 0) branchIndex = 0;
      else if (uiIndex == 1) branchIndex = 1;
      else if (uiIndex == 2) branchIndex = 3;
    } else {
      if (uiIndex == 0) branchIndex = 0;
      else if (uiIndex == 1) branchIndex = 2; // Sign In
    }

    bool initial = branchIndex == widget.navigationShell.currentIndex;
    
    // If the user just logged out, we want to reset the Sign In branch to its root
    // the next time they navigate to it, so they don't see leftover screens like OTP.
    if (branchIndex == 2 && resetSignInBranch) {
      initial = true;
      resetSignInBranch = false;
    }

    widget.navigationShell.goBranch(
      branchIndex,
      initialLocation: initial,
    );
  }
  final NotificationClickService notificationClickService=GetIt.instance.get<NotificationClickService>();
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    isLoginSuccess = context.read<BottomNavigationBloc>().isLoginSuccess;
    selectedIndex = context.read<BottomNavigationBloc>().selectedIndex;
    context.read<BottomNavigationBloc>().add(CheckUserLoginEvent());
    
    // If we're restoring a non-zero index (e.g. after a language sync), ensure the shell updates
    if (selectedIndex != 0) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) _goBranch(selectedIndex);
      });
    }
  }

  _getUserLocation() async {
    bool serviceEnabled;
    LocationPermission permission;
    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!mounted) return;
    if (!serviceEnabled) {
      // Re-verify after a short delay to prevent transient UI flash
      await Future.delayed(const Duration(milliseconds: 300));
      serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        if (mounted) {
          setState(() {
            locationPermission = false;
          });
        }
        return;
      }
    }
    permission = await Geolocator.checkPermission();

    if (permission == LocationPermission.denied ||
        permission == LocationPermission.deniedForever) {
      permission = await Geolocator.requestPermission();
      if (permission != LocationPermission.whileInUse &&
          permission != LocationPermission.always) {
        setState(() {
          locationPermission = false;
        });
        return;
      }
    }
    locationPermission = true;
    stratLocationTracking();
  }


  void checkRegionalSite(LatLng position,bool isNotification) {
    context.read<BottomNavigationBloc>().add(CheckForRegionalSites(position,isNotification));
  }


  void stratLocationTracking(){
    notificationClickService.isLocationTracking=true;
    context.read<BottomNavigationBloc>().add(StartLocationTracking());
  }


  showExitAppConfirmationPopUp(BuildContext context) {
    return showCupertinoDialog(
      context: context,
      builder: (ctx) => CupertinoAlertDialog(
        title: Text('exit_app'.tr()),
        content: Text('do_you_want_to_exit_the_app'.tr()),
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

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (!mounted) return;
    if (state == AppLifecycleState.resumed) {
      final currentRoute = GoRouterState.of(context).uri.path;
      final isOnSignInFlow = currentRoute.contains('signin') ||
                             currentRoute.contains('verifyotp') ||
                             currentRoute.contains('signup') ||
                             currentRoute.contains('forgotpassword') ||
                             currentRoute.contains('email-verification');
      // Only re-check if not currently in the middle of a sign-in flow
      if (!isOnSignInFlow) {
        context.read<BottomNavigationBloc>().add(CheckUserLoginEvent());
      }
    } else {
      print("State is $state");
    }
  }



  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Removed CheckUserLoginEvent() - it's already called in initState and didChangeAppLifecycleState
    // Calling it here was causing premature navigation to Explore screen during login flow,
    // especially on iPad where this lifecycle method is called more frequently
  }


  @override
  Widget build(BuildContext context) {
    return WillPopScope(child: BlocConsumer<BottomNavigationBloc, BottomNavigationState>(
      listener: (context, state) {
        print("State: ${state.runtimeType}");

        final currentRoute = GoRouterState.of(context).uri.path;
        final isOnSignInFlow = currentRoute.contains('signin') ||
                               currentRoute.contains('verifyotp') ||
                               currentRoute.contains('signup') ||
                               currentRoute.contains('forgotpassword') ||
                               currentRoute.contains('email-verification');

        if (state is AfterLoginState || (state is UserLoginSuccessState && state.token.isNotEmpty)) {
          if(notificationClickService.isLogin==null && !isOnSignInFlow){
            context.read<BottomNavigationBloc>().isLoginSuccess = true;
            notificationClickService.isLogin=true;
            isLoginSuccess=true;
            if (state is AfterLoginState) {
              selectedIndex = 2; // Tab 3: Me
              _goBranch(2);
            } else {
              _goBranch(0); // App startup or resume
            }
          }
          final now = DateTime.now();
          if (notificationClickService.lastLocationCheck == null || (now.difference(notificationClickService.lastLocationCheck!).inMinutes > 59)||(notificationClickService.isLocationTracking==null)) {
            notificationClickService.lastLocationCheck = now;
            _getUserLocation();
          }
        } else if (state is AfterLogOutState || state is DashboardUserLoggedFail) {
          final wasLoggedIn = context.read<BottomNavigationBloc>().isLoginSuccess;
          if (state is AfterLogOutState) {
            context.read<BottomNavigationBloc>().isLoginSuccess = false;
            notificationClickService.isLogin = null;
            notificationClickService.lastLocationCheck = null;
            isLoginSuccess = false;
            selectedIndex = 1; // Tab 2: SignIn
            resetSignInBranch = true;
            context.read<BottomNavigationBloc>().add(StopLocationTracking());
            _goBranch(1);
          } else if (state is DashboardUserLoggedFail && !wasLoggedIn && !isOnSignInFlow) {
            context.read<BottomNavigationBloc>().isLoginSuccess = false;
            notificationClickService.isLogin = null;
            notificationClickService.lastLocationCheck = null;
            isLoginSuccess = false;
            selectedIndex = 0;
            resetSignInBranch = true;
            context.read<BottomNavigationBloc>().add(StopLocationTracking());
            _goBranch(0);
          }
        } else if (state is OnTabClick) {
          selectedIndex = state.selected;
          _goBranch(state.selected); // Fixed: Use selectedIndex
        } else if(state is UpdateNotificationCountState){
          notificationCount=state.count??0;
        }else if(state is UpdateNotificationCountFcmState){
          notificationCount+=state.count??0;
        }
        else if (state is RefreshExploreState) {
         // Moved to explore_screen.dart
        }else if(state is StartGeolocationRequestedState){
           if(notificationClickService.isLocationTracking==null&&notificationClickService.isLogin!=null){
             _getUserLocation();
           }

        }else if (state is RegionalSitesFound) {
          print("site length ${state.sites.length}");
        } else if(state is GetChangeLocationState){
          notificationClickService.isLocationTracking=true;
          final LatLng  latLng=LatLng(state.changePosition.latitude, state.changePosition.longitude);
          notificationClickService.currentLocation=latLng;
          if(notificationClickService.isLogin!=null){
            checkRegionalSite(latLng,true);
          }
        }
      },
      builder: (context, state) {

isLoginSuccess=context.read<BottomNavigationBloc>().isLoginSuccess;
        //print("Selected Index: $selectedIndex, isLoginSuccess: $isLoginSuccess");

        return Scaffold(
          body: SizedBox(
            width: double.infinity,
            height: double.infinity,
            child: widget.navigationShell,
          ),
          bottomNavigationBar: BottomNavigationBar(
            currentIndex: isLoginSuccess ? selectedIndex : (selectedIndex >= 2 ? 0 : selectedIndex),
            onTap: (index) {
              print("Tab clicked: $index");
              context.read<BottomNavigationBloc>().add(OnTabClickEvent(index));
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
                label: "button_nav_tab_explore".tr(),
              ),
              BottomNavigationBarItem(
                icon: Stack(
                  clipBehavior: Clip.none,
                  children: [
                    SvgPicture.asset(
                      kHomeIcon,
                      color: selectedIndex == 1
                          ? Theme.of(context)
                          .bottomNavigationBarTheme
                          .selectedItemColor
                          : HexColor.fromHex("#A0A0A0"),
                      semanticsLabel: 'Explore',
                    ),

                    // 🔴 Notification Badge
                    if (notificationCount > 0)
                      Positioned(
                        right: -10,
                        top: -10,
                        child: Container(
                          padding: EdgeInsets.all(4),
                          decoration: BoxDecoration(
                            color:HexColor.fromHex("#007AFF"),
                            shape: BoxShape.circle,
                          ),
                          constraints: const BoxConstraints(
                            minWidth: 18,
                            minHeight: 18,
                          ),
                          child: Center(
                            child: Text(
                              notificationCount > 99
                                  ? '99+'
                                  : notificationCount.toString(),
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 12,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
                label: "button_nav_tab_home".tr(),
              ),

              BottomNavigationBarItem(
                icon: SvgPicture.asset(
                  kMeIcon,
                  color: selectedIndex == 2
                      ? Theme.of(context).bottomNavigationBarTheme.selectedItemColor
                      : HexColor.fromHex("#A0A0A0"),
                  semanticsLabel: 'Me',
                ),
                label: "button_nav_tab_me".tr(),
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
                label: "button_nav_tab_explore".tr(),
              ),
              BottomNavigationBarItem(
                icon: SvgPicture.asset(
                  kMeIcon,
                  color: selectedIndex == 1
                      ? Theme.of(context).bottomNavigationBarTheme.selectedItemColor
                      : HexColor.fromHex("#A0A0A0"),
                  semanticsLabel: 'SignIn',
                ),
                label: "button_nav_tab_sign_in".tr(),
              ),
            ],
          ),
        );
      },
    ), onWillPop: () async {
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
    });
  }

  locationEnableSettingDialog(BuildContext context, VoidCallback onUpdate) {
    return showCupertinoDialog(
      context: context,
      barrierDismissible: false, // <--- For clarity, but showCupertinoDialog is non-dismissible by default
      builder: (context) => WillPopScope(
        onWillPop: () async => false, // disable back button
        child: CupertinoAlertDialog(
          title: Text("label_location_service_disabled".tr()),
          content: Text("label_location_service_are_disabled_please_enable_services".tr()),
          actions: <Widget>[
            CupertinoDialogAction(
              isDestructiveAction: true,
              onPressed: () {
                onUpdate(); // trigger callback
                context.pop();
              },
              child: Text("label_open_setting".tr()),
            ),
          ],
        ),
      ),
    );
  }
}
