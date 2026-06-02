import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:tmo_institution/features/Activity/presentation/pages/activity_history_screen.dart';
import 'package:tmo_institution/features/analytics/presentation/bloc/analytics_bloc.dart';
import 'package:tmo_institution/features/collection/collection_item/presentation/pages/collection_item_screen.dart';
import 'package:tmo_institution/features/collection/collection_sub_collection/data/models/SubCollectionListDataItems.dart';
import 'package:tmo_institution/features/collection/collection_view/presentation/bloc/collection_view_bloc.dart';
import 'package:tmo_institution/features/organization/presentation/bloc/organization_bloc.dart';
import 'package:tmo_institution/features/organization_dashboard/presentation/pages/organization_dashboard_screen.dart';
import 'package:tmo_institution/features/siteVisitor/presentation/pages/site_visitors_screen.dart';
import 'package:tmo_institution/features/sites/site_item/presentation/pages/site_item_screen.dart';
import 'package:tmo_institution/widgets/tab_bar_section_header.dart';
import 'package:tmo_institution/widgets/tab_bar_section_tile.dart';
import '../../../collection/collection_item/presentation/pages/collection_sub_list_screen.dart';
import '../../../collection/collection_sub_collection/presentation/pages/sub_collection_screen.dart';
import '../../../collection/collection_view/presentation/pages/collection_view_screen.dart';
import '../../../collection/source/collelction_source_contact/presentation/pages/source_contact_screen.dart';
import '../../../collection/source/collelction_source_entity/presentation/pages/source_entity_screen.dart';
import '../../../dashboard/presentation/bloc/bottom_navigation_bloc.dart';
import '../../../organization_user/presentation/pages/organization_user_screen.dart';

class AnalyticsScreen extends StatefulWidget {
  static const String name = "Analytics";

  const AnalyticsScreen({super.key});

  @override
  State<AnalyticsScreen> createState() => _AnalyticsScreenState();
}

class _AnalyticsScreenState extends State<AnalyticsScreen> {
  var headerArray = [
    "label_org_data_arr_items".tr(),
    "analytics_array_label_people".tr()
  ];

  var organizationArray = [
    [
      "label_org_data_arr_items".tr(),
      "analytics_array_label_subcollections".tr(),
      "analytics_array_label_sites".tr()
    ],
    [
      "analytics_array_label_contacts".tr(),
      "analytics_array_label_entities".tr(),
      "analytics_array_label_organization_users".tr(),
      "analytics_array_label_site_visitors".tr()
    ]
  ];

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AnalyticsBloc, AnalyticsState>(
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
                                text: organizationArray[mainHeaderIndex][subArrayIndex],
                                onTap: (value) {
                                        switch(mainHeaderIndex){
                                          case 0 :{
                                            switch(subArrayIndex){
                                              case 0:{
                                                context.pushNamed(CollectionSubListScreen.name);
                                              }
                                              break;
                                              case 1:{
                                                context.pushNamed(SubCollectionScreen.name,extra: true);
                                              }
                                              break;
                                              case 2:{
                                                context.pushNamed(SiteItemScreen.name);
                                              }
                                              break;
                                            }
                                          }
                                          break;
                                          case 1:{
                                            switch(subArrayIndex){
                                              case 0:{
                                                context.pushNamed(SourceContactScreen.name);
                                              }
                                              break;
                                              case 1:{
                                                context.pushNamed(SourceEntityScreen.name);
                                              }
                                              break;
                                              case 2:{
                                                context.pushNamed(OrganizationUserScreen.name);
                                              }
                                              break;
                                              case 3:{
                                                context.pushNamed(SiteVisitorsScreen.name);
                                              }
                                              break;
                                            }
                                          }
                                          break;
                                        }
                                },
                              ),
                              if (mainHeaderIndex != organizationArray[mainHeaderIndex].length - 1)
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
        listener: (context, state) {


        });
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
                    const Positioned(
                      left: 0,
                      child: Icon(
                        Icons.arrow_back_ios,
                        color: Colors.blue,
                        size: 18,
                      ),
                    ),
                    Positioned(
                      left: 14,
                      child: Text(
                        'btn_text_back'.tr(),
                        style: const TextStyle(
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
            child: Text("txt_header_analytics".tr(),
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w600)),
          ),
        ],
      ),
    );
  }

  void showCollectionViewItemPopup(BuildContext context) {
    final collectionViewPopupBloc = BlocProvider.of<CollectionViewBloc>(context);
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
