import 'package:cached_network_image/cached_network_image.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:tmo_institution/core/extension/number_extension.dart';
import 'package:tmo_institution/features/Activity/presentation/pages/activity_history_screen.dart';
import 'package:tmo_institution/features/analytics/presentation/pages/analytics_screen.dart';
import 'package:tmo_institution/features/collection/collection_item/presentation/pages/collection_item_screen.dart';
import 'package:tmo_institution/features/collection/collection_item/presentation/pages/collection_sub_list_screen.dart';
import 'package:tmo_institution/features/collection/collection_view/presentation/bloc/collection_view_bloc.dart';
import 'package:tmo_institution/features/organization/presentation/bloc/organization_bloc.dart';
import 'package:tmo_institution/features/organization_dashboard/presentation/pages/organization_dashboard_screen.dart';
import 'package:tmo_institution/features/organization_data/presentation/pages/organization_data_screen.dart';
import 'package:tmo_institution/features/sites/site_item/presentation/pages/site_item_screen.dart';
import 'package:tmo_institution/widgets/tab_bar_section_header.dart';
import 'package:tmo_institution/widgets/tab_bar_section_tile.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/services/user_session_service.dart';
import '../../../../core/util/show_snackbar.dart';
import '../../../../widgets/section_data.dart';
import '../../../collection/collection_view/presentation/pages/collection_view_screen.dart';
import '../../../dashboard/presentation/bloc/bottom_navigation_bloc.dart';
import '../../../organization_settings/presentation/pages/organization_setting_screen.dart';
import '../../../organization_user/presentation/pages/organization_user_screen.dart';

class OrganizationScreen extends StatefulWidget {
  static const String name = "Organization";

  const OrganizationScreen({super.key});

  @override
  State<OrganizationScreen> createState() => _OrganizationScreenState();
}

class _OrganizationScreenState extends State<OrganizationScreen> with WidgetsBindingObserver {
  String name = "";
  String profileImageUrl = "";
  String bannerImageUrl = "";

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    profileImageUrl=GetIt.instance.get<UserSessionService>().organisationLogo??"";
    bannerImageUrl=GetIt.instance.get<UserSessionService>().organisationHomeImage??"";
    name=GetIt.instance.get<UserSessionService>().organisationName??"";
    if(name.isEmpty) {
      context.read<OrganizationBloc>().add(GetOrganizationDataEvent());
    }
  }



  @override
  void didUpdateWidget(covariant OrganizationScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if(context.read<BottomNavigationBloc>().isUpdateProfileHomeRefresh){
      context.read<OrganizationBloc>().add(GetOrganizationDataEvent());
      context.read<BottomNavigationBloc>().isUpdateProfileHomeRefresh=false;
    }
    //context.read<BottomNavigationBloc>().isRegionally = false;
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    //context.read<BottomNavigationBloc>().isRegionally = false;
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    print("AppLifecycleState: $state");
    if (state == AppLifecycleState.resumed) {
      context.read<OrganizationBloc>().add(GetOrganizationDataEvent());
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false, // prevent back
      onPopInvokedWithResult: (didPop, result) {
        if (!didPop) {
          context.read<BottomNavigationBloc>().add(OnTabClickEvent(0));
        }
      },
      child: BlocConsumer<OrganizationBloc, OrganizationState>(
        listener: (context, state) {
          if (state is GetProfileDataState) {
            context.read<BottomNavigationBloc>().isUpdateProfileHomeRefresh = false;
            context.read<BottomNavigationBloc>().isUpdateProfileMeRefresh = false;
            name = state.details.organisationDetail?.companyName ?? "";
            profileImageUrl = state.details.organisationDetail?.logoImage ?? "";
            bannerImageUrl = state.details.organisationDetail?.homeImage ?? "";
            setIsRegional(
              state.details.organisationDetail?.organizationType?.isRegional ?? false,
            );
          }else if (state is OrganizationDataFail && state.failure is NetworkFailure) {
            showSnackBarNoInternet(context);
          }
        },
        builder: (context, state) {
          return Scaffold(
            backgroundColor: Theme.of(context).appBarTheme.backgroundColor,
            body: NestedScrollView(
              reverse: false,
              headerSliverBuilder: (BuildContext context, bool innerBoxIsScrolled) {
                return [
                  SliverAppBar(
                    expandedHeight: 180,
                    backgroundColor: Theme.of(context).appBarTheme.backgroundColor,
                    automaticallyImplyLeading: false,
                    primary: false,
                    flexibleSpace: MediaQuery.removePadding(
                      context: context,
                      removeTop: true,
                      child: profileHeader(context),
                    ),
                  ),
                ];
              },
                body: CustomScrollView(
                  reverse: false,
                  slivers: [
                    SliverList(
                      delegate: SliverChildBuilderDelegate(
                            (context, index) {
                          final sections = _buildSections(context);
                          final section = sections[index];

                          return Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              TabBarSectionHeader(title: section.title),
                              ...section.items, // spacing between sections
                            ],
                          );
                        },
                        childCount: _buildSections(context).length,
                      ),
                    ),
                  ],
                ),
            ),
          );
        },
      ),
    );
  }

 Widget profileHeader(BuildContext context) {
    return
      Container(
        height: 180,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          image: DecorationImage(
            image: bannerImageUrl.isNotEmpty
                ? CachedNetworkImageProvider(bannerImageUrl)
                : const AssetImage('assets/other_images/temp.png') as ImageProvider,
            fit: BoxFit.cover,
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.only(top: 35),
          child: Row(
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20.0),
                child: SizedBox(
                  height: 60,
                  width: 60,
                  child: Container(
                    padding: const EdgeInsets.all(2),
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                    ),
                    child: CircleAvatar(
                      backgroundImage: profileImageUrl.isNotEmpty
                          ? NetworkImage(profileImageUrl)
                          : const AssetImage('assets/profile/profile_picture.png') as ImageProvider,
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
                          color: Colors.black.withOpacity(0.8),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 80),
            ],
          ),
        ),
      );

  }

  void setIsRegional(bool isRegional) {
    GetIt.instance<UserSessionService>().isRegional = isRegional;
    GetIt.instance<UserSessionService>().organisationHomeImage = bannerImageUrl;
    GetIt.instance<UserSessionService>().organisationLogo = profileImageUrl;
    GetIt.instance<UserSessionService>().organisationName = name;
    context.read<BottomNavigationBloc>().isRegionally = isRegional;
  }

  Future<void> _handleSiteNavigation() async {
    bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
    LocationPermission permission = await Geolocator.checkPermission();

    if (!serviceEnabled) {
      _showLocationDialog(openLocationSettings: true);
      return;
    }

    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        _showLocationDialog(openLocationSettings: false);
        return;
      }
    }

    if (permission == LocationPermission.deniedForever) {
      _showLocationDialog(openLocationSettings: false);
      return;
    }

    if (mounted) {
      context.pushNamed(SiteItemScreen.name);
    }
  }

  void _showLocationDialog({required bool openLocationSettings}) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    showCupertinoDialog(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) {
        return Center(
          child: Material(
            color: Colors.transparent,
            child: Container(
              constraints: const BoxConstraints(maxWidth: 280),
              margin: const EdgeInsets.symmetric(horizontal: 20.0),
              decoration: BoxDecoration(
                color: isDark ? Colors.grey[800] : Colors.white,
                borderRadius: BorderRadius.circular(10.0),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(top: 8.0, right: 8.0),
                    child: Align(
                      alignment: Alignment.topRight,
                      child: GestureDetector(
                        onTap: () => Navigator.of(dialogContext).pop(),
                        child: Icon(
                          CupertinoIcons.xmark,
                          size: 20,
                          color: isDark ? Colors.white : Colors.black,
                        ),
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 4.0),
                    child: Text(
                      openLocationSettings ? "Location Services Disabled" : "Location Permission Required",
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                        color: isDark ? Colors.white : Colors.black,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 2.0),
                    child: Text(
                      openLocationSettings
                          ? "Please enable device location services to use this feature."
                          : "Please grant location permission to the app in settings.",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w400,
                        color: isDark ? Colors.white : Colors.black,
                      ),
                    ),
                  ),
                  Container(
                    margin: const EdgeInsets.only(top: 8.0),
                    width: double.infinity,
                    height: 0.8,
                    color: CupertinoColors.systemGrey4.resolveFrom(context),
                  ),
                  GestureDetector(
                    onTap: () async {
                      Navigator.of(dialogContext).pop();
                      if (openLocationSettings) {
                        await Geolocator.openLocationSettings();
                      } else {
                        await Geolocator.openAppSettings();
                      }
                      await _recheckLocationStatus();
                    },
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(vertical: 10.0),
                      child: const Text(
                        'Open Settings',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: Colors.blue,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }


  List<SectionData> _buildSections(BuildContext context) {
    return [
      SectionData(
        title: "label_add_entity_organization".tr(),
        items: [
          TabBarSectionTile(
            text: "label_array_dashboard".tr(),
            onTap: (_) => context.pushNamed(OrganizationDashboardScreen.name),
          ),
          4.heightBox,
          TabBarSectionTile(
            text: "label_array_Collection".tr(),
            onTap: (_) => context.pushNamed(CollectionSubListScreen.name),
          ),
          4.heightBox,
          TabBarSectionTile(
            text: "label_array_activity".tr(),
            onTap: (_) => context.pushNamed(ActivityHistoryScreen.name),
          ),
          4.heightBox,
          TabBarSectionTile(
            text: "label_array_sites".tr(),
            onTap: (_) async => await _handleSiteNavigation(),
          ),
        ],
      ),

      SectionData(
        title: "label_array_admin".tr(),
        items: [
          TabBarSectionTile(
            text: "txt_header_analytics".tr(),
            onTap: (_) => context.pushNamed(AnalyticsScreen.name),
          ),
          4.heightBox,
          TabBarSectionTile(
            text: "label_array_org_data".tr(),
            onTap: (_) => context.pushNamed(OrganizationDataScreen.name),
          ),
          4.heightBox,
          TabBarSectionTile(
            text: "label_array_org_settings".tr(),
            onTap: (_) => context.pushNamed(OrganizationSettingsScreen.name),
          ),
          4.heightBox,
          TabBarSectionTile(
            text: "label_array_org_users".tr(),
            onTap: (_) {
              GetIt.instance.get<UserSessionService>().isDisableBack = true;
              context.pushNamed(OrganizationUserScreen.name);
            },
          ),
        ],
      ),
    ];
  }


  Future<void> _recheckLocationStatus() async {
    bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
    LocationPermission permission = await Geolocator.checkPermission();

    if (serviceEnabled &&
        (permission == LocationPermission.whileInUse ||
            permission == LocationPermission.always) &&
        mounted) {
      context.pushNamed(SiteItemScreen.name);
    } else if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            permission == LocationPermission.denied || permission == LocationPermission.deniedForever
                ? "Location permission still not granted"
                : "Location services still disabled",
          ),
          duration: const Duration(seconds: 2),
        ),
      );
    }
  }
}
