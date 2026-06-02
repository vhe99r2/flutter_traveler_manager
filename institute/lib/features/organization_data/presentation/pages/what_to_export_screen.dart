import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:tmo_institution/core/extension/number_extension.dart';
import 'package:tmo_institution/features/Activity/presentation/pages/activity_history_screen.dart';
import 'package:tmo_institution/features/analytics/presentation/bloc/analytics_bloc.dart';
import 'package:tmo_institution/features/collection/collection_category/presentation/pages/category_list_screen.dart';
import 'package:tmo_institution/features/collection/collection_item/presentation/pages/collection_item_screen.dart';
import 'package:tmo_institution/features/collection/collection_location/presentation/pages/location_list_screen.dart';
import 'package:tmo_institution/features/collection/collection_view/presentation/bloc/collection_view_bloc.dart';
import 'package:tmo_institution/features/organization/presentation/bloc/organization_bloc.dart';
import 'package:tmo_institution/features/organization_dashboard/presentation/pages/organization_dashboard_screen.dart';
import 'package:tmo_institution/features/organization_data/presentation/pages/export_data_screen.dart';
import 'package:tmo_institution/features/organization_data/presentation/widgets/export_data_enum.dart';
import 'package:tmo_institution/features/sites/site_item/presentation/pages/site_item_screen.dart';
import 'package:tmo_institution/widgets/tab_bar_radio_tile.dart';
import 'package:tmo_institution/widgets/tab_bar_section_header.dart';
import 'package:tmo_institution/widgets/tab_bar_section_tile.dart';
import '../../../collection/collection_sub_collection/presentation/pages/sub_collection_screen.dart';
import '../../../collection/collection_view/presentation/pages/collection_view_screen.dart';
import '../../../collection/source/collelction_source_contact/presentation/pages/source_contact_screen.dart';
import '../../../collection/source/collelction_source_contact_entity_type/presentation/pages/source_contact_entity_screen.dart';
import '../../../collection/source/collelction_source_entity/presentation/pages/source_entity_screen.dart';
import '../../../dashboard/presentation/bloc/bottom_navigation_bloc.dart';
import '../bloc/organization_data_bloc.dart';

class WhatToExportScreen extends StatefulWidget {
  static const String name = "WhatToExport";

  const WhatToExportScreen({super.key});

  @override
  State<WhatToExportScreen> createState() => _OrganizationDataScreenState();
}

class _OrganizationDataScreenState extends State<WhatToExportScreen> {
  ExportDataEnum _site = ExportDataEnum.collection;
  String selectedName = "Collection (Items)";
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<OrganizationDataBloc, OrganizationDataState>(
        builder: (context, state) {
          return Scaffold(
              body: SafeArea(
                  child: Container(
                      decoration: BoxDecoration(
                        color: Theme.of(context).appBarTheme.backgroundColor,
                        borderRadius: const BorderRadius.vertical(
                            top: Radius.circular(12)),
                      ),
                      child: Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Scrollable content below the static header
                            customHeader(),
                            Expanded(
                                child: SingleChildScrollView(
                                    // controller: scrollController,
                                    child: Container(
                                        padding: const EdgeInsets.symmetric(
                                            vertical: 10),
                                        color: Theme.of(context)
                                            .appBarTheme
                                            .backgroundColor,
                                        child: Column(
                                          mainAxisAlignment:
                                              MainAxisAlignment.start,
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            TabBarSectionHeader(title: "array_label_item".tr()),
                                            TabBarRadioTile(
                                                text: "label_export_data_collections_items".tr(),
                                                value:
                                                    ExportDataEnum.collection,
                                                groupValue: _site,
                                                onTap: (ExportDataEnum value) {
                                                  setState(() {
                                                    _site = value;
                                                  });
                                                }),
                                            5.heightBox,
                                            TabBarRadioTile(
                                                text: "label_org_data_arr_item_category".tr(),
                                                value:
                                                    ExportDataEnum.itemCategory,
                                                groupValue: _site,
                                                onTap: (ExportDataEnum value) {
                                                  setState(() {
                                                    _site = value;
                                                  });
                                                }),
                                            5.heightBox,
                                            TabBarRadioTile(
                                                text: "label_org_data_arr_item_in_method".tr(),
                                                value: ExportDataEnum.inMethods,
                                                groupValue: _site,
                                                onTap: (ExportDataEnum value) {
                                                  setState(() {
                                                    _site = value;
                                                  });
                                                }),
                                            5.heightBox,
                                            TabBarRadioTile(
                                                text: "label_org_data_arr_item_out_method".tr(),
                                                value:
                                                    ExportDataEnum.outMethods,
                                                groupValue: _site,
                                                onTap: (ExportDataEnum value) {
                                                  setState(() {
                                                    _site = value;
                                                  });
                                                }),
                                            5.heightBox,
                                            TabBarRadioTile(
                                                text: "label_org_data_arr_subcollection".tr(),
                                                value: ExportDataEnum
                                                    .sucollections,
                                                groupValue: _site,
                                                onTap: (ExportDataEnum value) {
                                                  setState(() {
                                                    _site = value;
                                                  });
                                                }),
                                            5.heightBox,
                                            TabBarRadioTile(
                                                text: "label_org_data_arr_locations".tr(),
                                                value: ExportDataEnum.locations,
                                                groupValue: _site,
                                                onTap: (ExportDataEnum value) {
                                                  setState(() {
                                                    _site = value;
                                                  });
                                                }),
                                            TabBarSectionHeader(
                                                  title: "analytics_array_label_people".tr()),
                                            TabBarRadioTile(
                                                text: "analytics_array_label_organization_users".tr(),
                                                value: ExportDataEnum
                                                    .organizationUsers,
                                                groupValue: _site,
                                                onTap: (ExportDataEnum value) {
                                                  setState(() {
                                                    _site = value;
                                                  });
                                                }),
                                            5.heightBox,
                                            TabBarRadioTile(
                                                text: "label_org_data_arr_permission_set".tr(),
                                                value: ExportDataEnum
                                                    .permissionSets,
                                                groupValue: _site,
                                                onTap: (ExportDataEnum value) {
                                                  setState(() {
                                                    _site = value;
                                                  });
                                                }),
                                            5.heightBox,
                                            TabBarRadioTile(
                                                text: "label_org_data_arr_org_roles".tr(),
                                                value: ExportDataEnum
                                                    .organizationRoles,
                                                groupValue: _site,
                                                onTap: (ExportDataEnum value) {
                                                  setState(() {
                                                    _site = value;
                                                  });
                                                }),
                                            5.heightBox,
                                            TabBarRadioTile(
                                                text: "label_org_data_arr_contacts".tr(),
                                                value: ExportDataEnum.contacts,
                                                groupValue: _site,
                                                onTap: (ExportDataEnum value) {
                                                  setState(() {
                                                    _site = value;
                                                  });
                                                }),
                                            5.heightBox,
                                            TabBarRadioTile(
                                                text: "label_org_data_arr_contact_type".tr(),
                                                value:
                                                    ExportDataEnum.contactTypes,
                                                groupValue: _site,
                                                onTap: (ExportDataEnum value) {
                                                  setState(() {
                                                    _site = value;
                                                  });
                                                }),
                                            5.heightBox,
                                            TabBarRadioTile(
                                                text: "label_org_data_arr_entities".tr(),
                                                value: ExportDataEnum.entities,
                                                groupValue: _site,
                                                onTap: (ExportDataEnum value) {
                                                  setState(() {
                                                    _site = value;
                                                  });
                                                }),
                                            5.heightBox,
                                            TabBarRadioTile(
                                                text: "label_org_data_arr_entity_type".tr(),
                                                value:
                                                    ExportDataEnum.entityTypes,
                                                groupValue: _site,
                                                onTap: (ExportDataEnum value) {
                                                  setState(() {
                                                    _site = value;
                                                  });
                                                }),
                                          ],
                                        ))))
                          ]))));
        },

        //       ListView.builder(
        //         itemCount: headerArray.length, // Main group count
        //         itemBuilder: (BuildContext context, int mainHeaderIndex) {
        //           return Column(
        //             crossAxisAlignment: CrossAxisAlignment.start,
        //             children: [
        //               if(mainHeaderIndex==0)customHeader(),
        //               TabBarSectionHeader(title: headerArray[mainHeaderIndex]),
        //               ListView.builder(
        //                 itemCount: organizationArray[mainHeaderIndex].length,
        //                 primary: false,
        //                 shrinkWrap: true,
        //                 physics: const NeverScrollableScrollPhysics(),
        //                 itemBuilder: (BuildContext context, int subArrayIndex) {
        //                   return Column(
        //                     children: [
        //                       TabBarRadioTile(
        //                         text: organizationArray[mainHeaderIndex]
        //                             [subArrayIndex],
        //                         onTap: (value) {
        //                           if (organizationArray[mainHeaderIndex]
        //                                   [subArrayIndex] ==
        //                               "Items") {
        //                             context
        //                                 .pushNamed(CollectionItemScreen.name);
        //                           } else if (organizationArray[mainHeaderIndex]
        //                                   [subArrayIndex] ==
        //                               "Item Category") {
        //                             context.pushNamed(CategoryListScreen.name);
        //                           }  else if (organizationArray[mainHeaderIndex]
        //                           [subArrayIndex] ==
        //                               "Item In Methods") {
        //                             context.pushNamed(CollectionItemScreen.name);
        //                           } else if (organizationArray[mainHeaderIndex]
        //                           [subArrayIndex] ==
        //                               "Item Out Methods") {
        //
        //                           }
        //                           else if (organizationArray[mainHeaderIndex]
        //                           [subArrayIndex] ==
        //                               "Sucollections") {
        //                             context.pushNamed(
        //                                 SubCollectionScreen.name);
        //                           }
        //                           else if (organizationArray[mainHeaderIndex]
        //                           [subArrayIndex] ==
        //                               "Locations") {
        //                             context.pushNamed(
        //                                 LocationListScreen.name);
        //                           }
        //                           else if (organizationArray[mainHeaderIndex]
        //                           [subArrayIndex] ==
        //                               "Permission Sets") {
        //
        //                           }
        //                           else if (organizationArray[mainHeaderIndex]
        //                           [subArrayIndex] ==
        //                               "Organization Roles") {
        //
        //                           }
        //
        //                           else if (organizationArray[mainHeaderIndex]
        //                                   [subArrayIndex] ==
        //                               "Contacts") {
        //                             context.pushNamed(
        //                                 SourceContactScreen.name);
        //                           }
        //                           else if (organizationArray[mainHeaderIndex]
        //                           [subArrayIndex] ==
        //                               "Contact Types") {
        //                             context.pushNamed(
        //                                 SourceContactEntityScreen.name,
        //                                 extra: ["", true]);
        //                           }
        //                           else if (organizationArray[mainHeaderIndex]
        //                           [subArrayIndex] ==
        //                               "Entity Types") {
        //                             context.pushNamed(
        //                                 SourceContactEntityScreen.name,
        //                                 extra: ["", false]);
        //                           } else if (organizationArray[mainHeaderIndex]
        //                           [subArrayIndex] ==
        //                               "Entities") {
        //                             context.pushNamed(
        //                                 SourceEntityScreen.name);
        //                           }else if (organizationArray[mainHeaderIndex]
        //                           [subArrayIndex] ==
        //                               "Organization Users") {
        //
        //                           } else if (organizationArray[mainHeaderIndex]
        //                           [subArrayIndex] ==
        //                               "Import") {
        //
        //                           }
        //                           else if (organizationArray[mainHeaderIndex]
        //                           [subArrayIndex] ==
        //                               "Export") {
        //                            context.pushNamed(ExportDataScreen.name);
        //                           }
        //                         }, value: ExportDataEnum.values[subArrayIndex],
        //                       ),
        //                       if (mainHeaderIndex !=
        //                           organizationArray[mainHeaderIndex].length - 1)
        //                         const SizedBox(height: 3)
        //                     ],
        //                   );
        //                 },
        //               ),
        //             ],
        //           );
        //         },
        //       ),
        //     ),
        //   );
        // },
        listener: (context, state) {});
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
            child: Text("label_what_to_export".tr(),
                style: Theme.of(context)
                    .textTheme
                    .bodyMedium
                    ?.copyWith(fontSize: 16, fontWeight: FontWeight.w600)),
          ),
          Align(
            alignment: Alignment.centerRight,
            child: Padding(
              padding: const EdgeInsets.only(right: 10),
              child: TextButton(
                onPressed: () {
                  print("Selected data-->$_site");
                  context.pop(_site);
                },
                style: TextButton.styleFrom(
                  padding: EdgeInsets.zero, // Remove padding
                  minimumSize: const Size(
                      0, 0), // Set the minimum size to match the icon size
                ),
                child:  Text(
                  "btn_save".tr(),
                  style: TextStyle(color: Colors.blue),
                ),
              ),
            ),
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
