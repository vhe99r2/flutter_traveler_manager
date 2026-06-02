import 'dart:io';
import 'dart:typed_data';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:tmo_institution/features/collection/collection_view/presentation/bloc/collection_view_bloc.dart';
import 'package:tmo_institution/features/organization_settings/presentation/bloc/organization_setting_bloc.dart';
import 'package:tmo_institution/features/organization_settings/presentation/pages/new_user_email_screen.dart';
import 'package:tmo_institution/features/organization_settings/presentation/pages/organization_home_image_screen.dart';
import 'package:tmo_institution/features/organization_settings/presentation/pages/organization_logo_image_screen.dart';
import 'package:tmo_institution/features/plan_and_usage/organization_plan_and_usage/presentation/pages/organization_plan_and_usage_screen.dart';
import 'package:tmo_institution/widgets/tab_bar_section_header.dart';
import 'package:tmo_institution/widgets/tab_bar_section_tile.dart';
import '../../../collection/collection_view/presentation/pages/collection_view_screen.dart';
import 'new_organization_description_screen.dart';
import 'organization_information_screen.dart';

class OrganizationSettingsScreen extends StatefulWidget {
  static const String name = "OrganizationSettingsScreen";

  const OrganizationSettingsScreen({super.key});

  @override
  State<OrganizationSettingsScreen> createState() =>
      _OrganizationSettingScreenState();
}

class _OrganizationSettingScreenState
    extends State<OrganizationSettingsScreen> {
  var headerArray = ["label_add_entity_organization".tr()];
  //  "Billing and Payments",
  var organizationArray = [
    [
      "org_setting_arr_org_info".tr(),
      "org_setting_arr_plan_usage".tr(),
      "label_home_screen_image".tr(),
      "org_setting_arr_logo_image".tr(),
      "org_setting_arr_org_description".tr(),
      "org_setting_arr_new_user_email".tr(),
    ],
  ];
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<OrganizationSettingsBloc, OrganizationSettingsState>(
        builder: (context, state) {
          return Scaffold(
            body: SafeArea(
              child: ListView.builder(
                itemCount: headerArray.length, // Main group count
                itemBuilder: (BuildContext context, int mainHeaderIndex) {
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (mainHeaderIndex == 0) customHeader(),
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
                                onTap: (value) async {
                                  if (organizationArray[mainHeaderIndex]
                                          [subArrayIndex] ==
                                      "label_home_screen_image".tr()) {
                                    context.pushNamed(
                                        OrganizationHomeImageScreen.name);
                                  } else if (organizationArray[mainHeaderIndex]
                                          [subArrayIndex] ==
                                      "org_setting_arr_logo_image".tr()) {
                                    context.pushNamed(
                                        OrganizationLogoImageScreen.name);
                                  }  else if (organizationArray[mainHeaderIndex]
                                  [subArrayIndex] ==
                                      "org_setting_arr_org_description".tr()) {
                                    context.pushNamed(
                                        NewOrganizationDescriptionScreen.name);
                                  }else if (organizationArray[mainHeaderIndex]
                                          [subArrayIndex] ==
                                      "org_setting_arr_new_user_email".tr()) {
                                    context.pushNamed(NewUserEmailScreen.name);
                                  } else if (organizationArray[mainHeaderIndex]
                                          [subArrayIndex] ==
                                      "org_setting_arr_org_info".tr()) {
                                    context.pushNamed(OrganizationInformationScreen.name);
                                  } else if (organizationArray[mainHeaderIndex]
                                          [subArrayIndex] ==
                                      "org_setting_arr_plan_usage".tr()) {
                                    context.pushNamed(
                                        OrganizationPlanAndUsageScreen.name);
                                  }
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
            ),
          );
        },
        listener: (context, state) {});
  }

  Future<Uint8List> fileToUint8List(File file) async {
    return await file.readAsBytes();
  }

  Widget customHeader() {
    return SizedBox(
      height: 54,
      child: Stack(
        children: [
          SizedBox(
            width: 80,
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
                )),
          ),
          Center(
            child: Text("label_header_setting".tr(),
                style: Theme.of(context)
                    .textTheme
                    .bodyMedium
                    ?.copyWith(fontSize: 16, fontWeight: FontWeight.w600)),
          ),
        ],
      ),
    );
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
}
