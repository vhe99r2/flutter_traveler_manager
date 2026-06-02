import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:tmo_institution/core/services/user_session_service.dart';
import 'package:tmo_institution/features/Activity/presentation/pages/activity_history_screen.dart';
import 'package:tmo_institution/features/analytics/presentation/bloc/analytics_bloc.dart';
import 'package:tmo_institution/features/collection/collection_category/presentation/pages/category_list_screen.dart';
import 'package:tmo_institution/features/collection/collection_item/presentation/pages/collection_item_screen.dart';
import 'package:tmo_institution/features/collection/collection_location/presentation/pages/location_list_screen.dart';
import 'package:tmo_institution/features/collection/collection_view/presentation/bloc/collection_view_bloc.dart';
import 'package:tmo_institution/features/organization/presentation/bloc/organization_bloc.dart';
import 'package:tmo_institution/features/organization_dashboard/presentation/pages/organization_dashboard_screen.dart';
import 'package:tmo_institution/features/organization_data/presentation/pages/export_data_screen.dart';
import 'package:tmo_institution/features/organization_data/presentation/pages/item_in_method_screen.dart';
import 'package:tmo_institution/features/organization_data/presentation/pages/item_out_method_screen.dart';
import 'package:tmo_institution/features/organization_permission_sets/presentation/pages/organization_permission_screen.dart';
import 'package:tmo_institution/features/organization_roles/presentation/pages/organization_role_screen.dart';
import 'package:tmo_institution/features/organization_user/presentation/pages/organization_user_screen.dart';
import 'package:tmo_institution/features/sites/site_item/presentation/pages/site_item_screen.dart';
import 'package:tmo_institution/widgets/tab_bar_section_header.dart';
import 'package:tmo_institution/widgets/tab_bar_section_tile.dart';
import '../../../collection/collection_item/presentation/pages/collection_sub_list_screen.dart';
import '../../../collection/collection_sub_collection/presentation/pages/sub_collection_screen.dart';
import '../../../collection/collection_view/presentation/pages/collection_view_screen.dart';
import '../../../collection/source/collelction_source_contact/presentation/pages/source_contact_screen.dart';
import '../../../collection/source/collelction_source_contact_entity_type/presentation/pages/source_contact_entity_screen.dart';
import '../../../collection/source/collelction_source_entity/presentation/pages/source_entity_screen.dart';
import '../../../dashboard/presentation/bloc/bottom_navigation_bloc.dart';
import '../bloc/organization_data_bloc.dart';

class OrganizationDataScreen extends StatefulWidget {
  static const String name = "OrganizationData";

  const OrganizationDataScreen({super.key});

  @override
  State<OrganizationDataScreen> createState() => _OrganizationDataScreenState();
}

class _OrganizationDataScreenState extends State<OrganizationDataScreen> {
  var headerArray = ["Items", "People", "Misc."];

  var organizationArray = [
    [
      "Items",
      "Item Category",
      "Item In Methods",
      "Item Out Methods",
      "Subcollections",
      "Locations"
    ],
    [
      "Organization Users",
      "Permission Sets",
      "Organization Roles",
      "Contacts",
      "Contact Types",
      "Entities",
      "Entity Types"
    ],
    ["Import", "Export"]
  ];

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<OrganizationDataBloc, OrganizationDataState>(
        builder: (context, state) {
          return Scaffold(
            appBar: AppBar(
              elevation: 0,
              backgroundColor: Theme.of(context).appBarTheme.backgroundColor,
              title: Text("label_org_data_header".tr(),
                  style: Theme.of(context)
                      .textTheme
                      .bodyMedium
                      ?.copyWith(fontWeight: FontWeight.w600),
            ) ,leadingWidth: 150,leading:  SizedBox(width: 80,
              child: TextButton(
                  onPressed: () {
                    context.pop();
                  },
                  child: Stack(
                    alignment: Alignment.centerLeft,
                    children: [
                      Positioned(
                        left: 0,
                        child: Icon(
                          Icons.arrow_back_ios,
                          color: Colors.blue,
                          size: 18, // Adjust size as per your requirement
                        ),
                      ),
                      Positioned(
                        left: 14, // Offset text a bit to overlap with the icon
                        child: Text(
                          'btn_text_back'.tr(),
                          style: TextStyle(
                            color: Colors.blue,
                            fontSize: 18,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ],
                  )
              ),
            ),
            ),
            body: SafeArea(
              child: Column(
                  children: [
                //  customHeader(),
                Expanded( // Wrap ListView in Expanded
                    child:  SizedBox(
                      width: double.infinity,
                      height: MediaQuery.of(context).size.height*0.5,
                      child:
                      ListView.builder(
                                    itemCount: headerArray.length, // Main group count
                                    itemBuilder: (BuildContext context, int mainHeaderIndex) {
                                      return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      TabBarSectionHeader(title: headerArray[mainHeaderIndex]),
                      ListView.builder(
                        itemCount: organizationArray[mainHeaderIndex].length,
                        primary: false,
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemBuilder: (BuildContext context, int subArrayIndex) {
                          return Column(
                            children: [
                              TabBarSectionTile(
                                text: organizationArray[mainHeaderIndex]
                                    [subArrayIndex],
                                onTap: (value) {
                                  _handleNavigation( mainHeaderIndex, subArrayIndex);
                                },
                              ),
                              if (mainHeaderIndex !=
                                  organizationArray[mainHeaderIndex].length - 1)
                                const SizedBox(height: 3)
                            ],
                          );
                        },
                      ),
                    ],
                                      );
                                    },
                                  ),

                ))
                  ])
            ),
          );
        },
        listener: (context, state) {});
  }

  Widget customHeader(BuildContext context) {
    return
      Container(
        color: Theme.of(context).appBarTheme.backgroundColor,
        child:
      SizedBox(
      height: 54,
      child: Stack(
        children: [
          SizedBox(
            width: 80,
            child: TextButton(
                onPressed: () {
                  context.pop();
                },
                child:  Stack(
                  alignment: Alignment.centerLeft,
                  children: [
                    Positioned(
                      left: 0,
                      child: Icon(
                        Icons.arrow_back_ios,
                        color: Colors.blue,
                        size: 18, // Adjust size as per your requirement
                      ),
                    ),
                    Positioned(
                      left: 14, // Offset text a bit to overlap with the icon
                      child: Text(
                        'btn_text_back'.tr(),
                        style: TextStyle(
                          color: Colors.blue,
                          fontSize: 18,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ],
                )),
          ),
          Center(
            child: Text("label_org_data_header".tr(),
                style: Theme.of(context)
                    .textTheme
                    .bodyMedium
                    ?.copyWith(fontWeight: FontWeight.w600)),
          ),
        ],
      ),
    ) );
  }

  void showCollectionViewItemPopup(BuildContext context) {
    final collectionViewPopupBloc =
        BlocProvider.of<CollectionViewBloc>(context);
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return BlocProvider.value(
          value: collectionViewPopupBloc,
          child: const CollectionViewScreen(),
        );
      },
    );
  }

  void _handleNavigation(int mainHeaderIndex, int subArrayIndex) {
    switch (mainHeaderIndex) {
      case 0:
        switch (subArrayIndex) {
          case 0:
            context
                .pushNamed(CollectionSubListScreen.name);
            break;
          case 1:
            GetIt.instance.get<UserSessionService>().isDisableBack=true;
            context.pushNamed(CategoryListScreen.name,extra: true);
            context.read<BottomNavigationBloc>().isSelectedBack=true;
            break;
          case 2:
            GetIt.instance.get<UserSessionService>().isDisableBack=true;
            context
                .pushNamed(ItemInMethodeScreen.name);
            context.read<BottomNavigationBloc>().isSelectedBack=true;
            break;
          case 3:
            GetIt.instance.get<UserSessionService>().isDisableBack=true;
            context
                .pushNamed(ItemOutMethodeScreen.name);
            context.read<BottomNavigationBloc>().isSelectedBack=true;
            break;
          case 4:
            GetIt.instance.get<UserSessionService>().isDisableBack=true;
            context.pushNamed(SubCollectionScreen.name,extra: true);
            context.read<BottomNavigationBloc>().isSelectedBack=true;
            break;
          case 5:
            GetIt.instance.get<UserSessionService>().isDisableBack=true;
            context.pushNamed(LocationListScreen.name,extra: true);
          //  context.read<BottomNavigationBloc>().isSelectedBack=true;
            break;
        }
        break;
      case 1:
        switch (subArrayIndex) {
          case 0:
            GetIt.instance.get<UserSessionService>().isDisableBack=true;
            context
                .pushNamed(OrganizationUserScreen.name);
            context.read<BottomNavigationBloc>().isSelectedBack=true;
            break;
          case 1:
            GetIt.instance.get<UserSessionService>().isDisableBack=true;
            context.pushNamed(
                OrganizationPermissionScreen.name);
           // context.read<BottomNavigationBloc>().isSelectedBack=true;
            break;
          case 2:
            GetIt.instance.get<UserSessionService>().isDisableBack=true;
            context
                .pushNamed(OrganizationRoleScreen.name);
            context.read<BottomNavigationBloc>().isSelectedBack=true;
            break;
          case 3:
            GetIt.instance.get<UserSessionService>().isDisableBack=true;
            context.pushNamed(SourceContactScreen.name);
            context.read<BottomNavigationBloc>().isSelectedBack=true;
            break;
          case 4:
            GetIt.instance.get<UserSessionService>().isDisableBack=true;
            context.pushNamed(
                SourceContactEntityScreen.name,
                extra: ["", true]);
            context.read<BottomNavigationBloc>().isSelectedBack=true;
            break;
          case 5:
            GetIt.instance.get<UserSessionService>().isDisableBack=true;
            context.pushNamed(SourceEntityScreen.name);
            context.read<BottomNavigationBloc>().isSelectedBack=true;
            break;
          case 6:
            GetIt.instance.get<UserSessionService>().isDisableBack=true;
            context.pushNamed(
                SourceContactEntityScreen.name,
                extra: ["", false]);
            context.read<BottomNavigationBloc>().isSelectedBack=true;
            break;
        }
        break;
      case 2:
        switch (subArrayIndex) {
          case 0:

            break;
          case 1:
            context.pushNamed(ExportDataScreen.name);

            break;

        }
        break;
    }
  }
}


