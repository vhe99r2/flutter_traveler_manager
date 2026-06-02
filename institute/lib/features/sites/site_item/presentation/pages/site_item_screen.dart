import 'dart:core';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:go_router/go_router.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:tmo_institution/core/extension/color_code_extension.dart';
import 'package:tmo_institution/core/extension/number_extension.dart';
import 'package:tmo_institution/features/sites/siteMapPreview/presentation/pages/site_map_preview_screen.dart';
import 'package:tmo_institution/features/sites/site_create/presentation/pages/site_create_screen.dart';
import 'package:tmo_institution/features/plan_and_usage/organization_plan_and_usage/presentation/pages/organization_plan_detail_screen.dart';
import 'package:tmo_institution/features/sites/site_duplicate/presentation/pages/site_duplicate_screen_content_intended.dart';
import 'package:tmo_institution/features/sites/site_item/data/models/TmoSiteDataItems.dart';
import 'package:tmo_institution/features/sites/site_item/presentation/bloc/site_item_bloc.dart';
import 'package:tmo_institution/features/sites/site_item/presentation/bloc/site_item_state.dart';
import 'package:tmo_institution/features/sites/site_item/presentation/widgets/grid_item_tmo_site.dart';
import 'package:tmo_institution/widgets/collection/model_viewer_widget.dart';
import 'package:tmo_institution/widgets/data_unavialble_widget.dart';
import '../../../../../core/error/failures.dart';
import '../../../../../core/util/Debouncer.dart';
import '../../../../../core/util/show_snackbar.dart';
import '../../../../../widgets/common_class.dart';
import '../../../../dashboard/presentation/bloc/bottom_navigation_bloc.dart';

class SiteItemScreen extends StatefulWidget {
  const SiteItemScreen({super.key});

  static const String name = "SiteItem";

  @override
  State<SiteItemScreen> createState() => SiteItemScreenState();
}

class SiteItemScreenState extends State<SiteItemScreen> {
  final ScrollController _scrollController = ScrollController();
  final TextEditingController _searchController = TextEditingController();
  bool isLoadingMore = false;
  final List<TmoSiteDataItems> siteItemList = <TmoSiteDataItems>[];
  final _debouncer = Debouncer(milliseconds: 1500);
  DateTime? startDate, endDate;

  // Add these new variables to manage hierarchical structure
  List<TmoSiteDataItems> hierarchicalSiteList = <TmoSiteDataItems>[];
  Map<int, List<TmoSiteDataItems>> childSitesMap = {};
  Set<int> expandedSites = {}; // Track which parent sites are expanded

  @override
  void dispose() {
    EasyLoading.dismiss();
    _scrollController.dispose();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    _checkLocationPermission();
    _scrollController.addListener(() {
      if (_scrollController.position.pixels == _scrollController.position.maxScrollExtent) {
        if (!isLoadingMore && context.read<SiteItemBloc>().totalPage > context.read<SiteItemBloc>().currentPage) {
          _loadMoreData();
        }
      }
    });
  }

  // New method to organize sites hierarchically
  void _organizeSitesHierarchically() {
    hierarchicalSiteList.clear();
    childSitesMap.clear();

    // Separate parent sites and child sites
    List<TmoSiteDataItems> parentSites = [];
    List<TmoSiteDataItems> childSites = [];

    for (var site in siteItemList) {
      if (site.parentSiteId == null) {
        parentSites.add(site);
      } else {
        childSites.add(site);
      }
    }

    // Group child sites by parent ID
    for (var childSite in childSites) {
      int parentId = childSite.parentSiteId!.toInt();
      if (childSitesMap.containsKey(parentId)) {
        childSitesMap[parentId]!.add(childSite);
      } else {
        childSitesMap[parentId] = [childSite];
      }
    }

    // Create hierarchical list
    hierarchicalSiteList = parentSites;
  }

  Future<void> _checkLocationPermission() async {
    if (await CommonClass.requestLocationPermission(context,
        showPopUp: false)) {
      fetchCurrentLocation();
    }
  }

  void fetchCurrentLocation() {
    context.read<SiteItemBloc>().add(GetCurrentLocationItemEvent());
  }

  @override
  void didUpdateWidget(covariant SiteItemScreen oldWidget) {
    if (context.read<BottomNavigationBloc>().isTmoSiteAddAndEditRefresh) {
      context.read<BottomNavigationBloc>().isTmoSiteAddAndEditRefresh = false;
    }
    super.didUpdateWidget(oldWidget);
  }

  Padding searchBar() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 5, 16, 16),
      child: SizedBox(
        height: 40,
        child: TextField(
          controller: _searchController,
          style: Theme.of(context).textTheme.titleSmall?.copyWith(fontSize: 18),
          onChanged: (value) {
            _debouncer.run(() {
              context.read<SiteItemBloc>().totalPage = 1;
              context.read<SiteItemBloc>().currentPage = 1;
              context.read<SiteItemBloc>().search = value;
              context.read<SiteItemBloc>().add(const SiteListGetDataEvent());
            });
          },
          decoration: InputDecoration(
            contentPadding: EdgeInsets.zero,
            hintText: 'hint_txt_search'.tr(),
            prefixIcon: const Icon(Icons.search),
            suffixIcon: _searchController.text.isNotEmpty
                ? IconButton(
              icon: const Icon(Icons.clear),
              onPressed: () {
                _searchController.clear();
                context.read<SiteItemBloc>().totalPage = 1;
                context.read<SiteItemBloc>().currentPage = 1;
                context.read<SiteItemBloc>().search = "";
                context
                    .read<SiteItemBloc>()
                    .add(const SiteListGetDataEvent());
              },
            )
                : null,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12.0),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSkeletonView(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Padding(
                padding: EdgeInsets.only(left: 10, right: 10),
                child: Row(
                  children: [
                    Skeletonizer(
                        child: Container(
                          height: 30,
                          width: 20,
                          color: Colors.white,
                        )),
                    5.widthBox,
                    Skeletonizer(
                        child: Text(
                          "Back",
                          style: TextStyle(fontSize: 18),
                        )),
                    Expanded(
                        child: Center(
                          child: Skeletonizer(
                              child: Text(
                                "Sites",
                                style: TextStyle(fontSize: 22),
                              )),
                        )),
                    Expanded(
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            Skeletonizer(
                                child: Container(
                                  height: 30,
                                  width: 20,
                                  color: Colors.white,
                                )),
                            10.widthBox,
                            Skeletonizer(
                                child: Container(
                                  height: 30,
                                  width: 20,
                                  color: Colors.white,
                                )),
                          ],
                        )),
                  ],
                ),
              ),
              const SizedBox(height: 25),
              Padding(
                padding: EdgeInsets.only(left: 10, right: 10),
                child: Center(
                  child: Skeletonizer(
                      child: Container(
                        height: 40,
                        width: MediaQuery.of(context).size.width * 0.9,
                        color: Colors.white,
                      )),
                ),
              ),
              const SizedBox(height: 20),
              Padding(
                  padding: EdgeInsets.only(left: 10, right: 10),
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: Skeletonizer(
                        child: Text(
                          "136 Sites",
                          style: TextStyle(fontSize: 22),
                        )),
                  )),
              const SizedBox(height: 20),
              Column(
                  children: List.generate(
                      10,
                          (index) => Skeletonizer(
                        child: Column(
                          children: [
                            Container(
                              height: 55,
                              width: double.infinity,
                              color: Colors.white,
                            ),
                            const SizedBox(height: 5),
                          ],
                        ),
                      )))
            ],
          )),
    );
  }

  Widget customHeader(BuildContext context) {
    return SizedBox(
      height: 54,
      child: Stack(
        children: [
          SizedBox(
            width: 80,
            child: TextButton(
                onPressed: () {
                  Navigator.pop(context);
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
            child: Text("analytics_array_label_sites".tr(),
                style: Theme.of(context)
                    .textTheme
                    .bodyMedium
                    ?.copyWith(fontWeight: FontWeight.w600)),
          ),
          Positioned(
            right: 0,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextButton(
                  onPressed: () {
                    context.read<SiteItemBloc>().isGrid =
                    !context.read<SiteItemBloc>().isGrid;
                    setState(() {});
                  },
                  style: TextButton.styleFrom(
                    padding: EdgeInsets.zero,
                    minimumSize: const Size(0, 0),
                  ),
                  child: SizedBox(
                    width: 20,
                    height: 20,
                    child: Icon(
                      context.read<SiteItemBloc>().isGrid
                          ? Icons.view_list
                          : Icons.grid_view,
                      color: Colors.blue,
                    ),
                  ),
                ),
                TextButton(
                  onPressed: () async {
                  checkAccessPlan(-1);
                  },
                  style: TextButton.styleFrom(
                    padding: EdgeInsets.zero,
                    minimumSize: const Size(0, 0),
                  ),
                  child: const SizedBox(
                    width: 30,
                    height: 30,
                    child: Icon(
                      Icons.add,
                      color: Colors.blue,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<SiteItemBloc, SiteItemState>(builder: (context, state) {
      EasyLoading.dismiss();
      if (state is SiteItemListLoading && siteItemList.isEmpty) {
        return _buildSkeletonView(context);
      }
      return mainUi(context);
    }, listener: (context, state) {
      if (state is SiteItemListFail) {
        try {
          if (state.failure is ExceptionFailure) {
            showSnackBar(context, state.failure.props.first.toString());
          } else if (state.failure is NetworkFailure) {
            showSnackBar(context, "error_message_no_internet_available".tr());
          } else if (state.failure is CacheFailure) {
            print(" CacheFailure no token");
          }
        } catch (e) {
          print("Exception no token");
        }
      } else if (state is SiteItemListSuccess) {
        if ((siteItemList.length + state.response.length) > 10) {
          isLoadingMore = false;
        }
        if (context.read<SiteItemBloc>().currentPage == 1) {
          siteItemList.clear();
        }
        siteItemList.addAll(state.response);
        _organizeSitesHierarchically(); // Organize sites after loading
      }else if(state is CheckAccessPlanSiteSuccess){
        if(state.isActive){
          if(state.index==-1){
            _goToCreateCollection();
          }else{
            editData(state.index);
          }

        }else{
          upgradePlanPopUp();
        }
      } else if (state is CreateDuplicateSiteSuccess) {
        _showCupertinoDialog();
      } else if(state is UpdateSiteStatusSuccess){
        context.read<SiteItemBloc>().currentPage =1;
        context.read<SiteItemBloc>().add(const SiteListGetDataEvent());
        showSnackBar(context, "Updated Successfully");
      }else if(state is GetCurrentLocationItemState){
        updateCurrentLocation(state.currentLatlng);
        siteListApiCall();
      }else if (state is DeleteItemListSuccess) {
        showSnackBar(context, "Deleted Successfully");
      }
    });
  }

  void _goToCreateCollection()async{
    var data =
    await context.pushNamed(SiteCreateViewScreen.name);
    if (data != null) {
      context
          .read<SiteItemBloc>()
          .add(const SiteListGetDataEvent());
    }
  }
  upgradePlanPopUp() {
    return showCupertinoDialog(
      context: context,
      builder: (context) => CupertinoAlertDialog(
        title: Text('plan_limits_exceeded'.tr()),
        content: Text('message_for_plan_upgrade'.tr()),
        actions: <Widget>[
          CupertinoDialogAction(
            child: Text('cancel'.tr()),
            onPressed: () => Navigator.of(context).pop(),
          ),
          CupertinoDialogAction(
            onPressed: () {
              Navigator.of(context).pop();
              this.context.pushNamed(OrganizationPlanDetailScreen.name);
            },
            child: Text('txt_upgrade'.tr()),
          ),
        ],
      ),
    );
  }

  void updateCurrentLocation(LatLng currentLatlng){
    context.read<BottomNavigationBloc>().currentLocation = currentLatlng;
  }

  Widget mainUi(BuildContext context) {
   var isShowingLoading =isLoadingMore;
    return Scaffold(
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            customHeader(context),
            searchBar(),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 5, 16, 16),
              child: Text(
                "${context.read<SiteItemBloc>().totalCount} ${"Sites".tr()}",
                style: Theme.of(context).textTheme.titleSmall
                    ?.copyWith(fontWeight: FontWeight.w600),
              ),
            ),
            if (hierarchicalSiteList.isNotEmpty) buildSortableRow(context),
            // Modified List of Items with hierarchical structure
            (hierarchicalSiteList.isEmpty && !isLoadingMore)
                ? const DataUnavialbleWidget()
                : Expanded(
              child: Container(
                color: Theme.of(context).appBarTheme.backgroundColor,
                child: _buildHierarchicalList(isShowingLoading),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // New method to build hierarchical list
  Widget _buildHierarchicalList(bool isShowingLoading) {
    List<Widget> listItems = [];

    for (int parentIndex = 0; parentIndex < hierarchicalSiteList.length; parentIndex++) {
      TmoSiteDataItems parentSite = hierarchicalSiteList[parentIndex];
      bool hasChildSites = childSitesMap.containsKey(parentSite.tmoSiteId);
      bool isExpanded = expandedSites.contains(parentSite.tmoSiteId);

      // Add parent site
      listItems.add(_buildSiteItem(parentSite, isParent: true, hasChildren: hasChildSites, isExpanded: isExpanded, onTap: () {
        _handleParentSiteTap(parentSite, hasChildSites);
      }));

      // Add divider after parent
      listItems.add(const Divider(height: 5, color: Colors.transparent));

      // Add child sites if expanded
      if (hasChildSites && isExpanded) {
        List<TmoSiteDataItems> childSites = childSitesMap[parentSite.tmoSiteId]!;
        for (TmoSiteDataItems childSite in childSites) {
          listItems.add(_buildSiteItem(childSite, isParent: false, onTap: () {
            _handleChildSiteTap(childSite);
          }));
          listItems.add(const Divider(height: 5, color: Colors.transparent));
        }
      }
    }

    // Add loading indicator if needed
    if (isShowingLoading) {
      listItems.add(const Center(
        child: Padding(
          padding: EdgeInsets.all(8.0),
          child: CircularProgressIndicator(),
        ),
      ));
    }

    return ListView(
      controller: _scrollController,
      children: listItems,
    );
  }

// Modified _buildSiteItem to fix child site tap handling
  Widget _buildSiteItem(TmoSiteDataItems site, {required bool isParent, bool hasChildren = false, bool isExpanded = false, required VoidCallback onTap}) {
    return GestureDetector(
      onTap: () {
        if (isParent && hasChildren) {
          // For parent sites with children, toggle expand/collapse
          setState(() {
            if (expandedSites.contains(site.tmoSiteId)) {
              expandedSites.remove(site.tmoSiteId);
            } else {
              expandedSites.add(site.tmoSiteId!);
            }
          });
        } else {
          // For child sites or parent sites without children, show action sheet
          int index = siteItemList.indexWhere((s) => s.tmoSiteId == site.tmoSiteId);
          if (index != -1) {
            _deleteEditItemSheet(context, index, isChildSite: !isParent);
          }
        }
      },
      onLongPress: isParent
          ? () {
        // Long-press for parent sites to show action sheet
        int index = siteItemList.indexWhere((s) => s.tmoSiteId == site.tmoSiteId);
        if (index != -1) {
          _deleteEditItemSheet(context, index, isChildSite: false);
        }
      }
          : null, // No long-press for child sites
      child: Container(
        margin: EdgeInsets.only(left: isParent ? 0 : 20),
        child: context.read<SiteItemBloc>().isGrid
            ? _buildListViewSite(site, hasChildren, isExpanded, isParent)
            : GridItemTmoSite(
          onClick: (value) {
            context.pushNamed(SiteMapPreviewsScreen.name, extra: value);
          },
          siteItemList: site,
        ),
      ),
    );
  }


  // Modified list view site item to show expand/collapse icon
  Widget _buildListViewSite(TmoSiteDataItems site, bool hasChildren, bool isExpanded, bool isParent) {
    return siteItemRowWithExpandIcon(
      site.photoAlbumName!,
      site.statusType!,
      site.isDraft!,
      site.createdAt!.substring(0, 10),
      site.mainImage ?? "",
      Colors.green,
      site.statusType!,
      context,
      hasChildren: hasChildren,
      isExpanded: isExpanded,
      isParent: isParent,
    );
  }
  void _handleParentSiteTap(TmoSiteDataItems parentSite, bool hasChildSites) {
    if (hasChildSites) {
      // Toggle expand/collapse on tap
      setState(() {
        if (expandedSites.contains(parentSite.tmoSiteId)) {
          expandedSites.remove(parentSite.tmoSiteId);
        } else {
          expandedSites.add(parentSite.tmoSiteId!);
        }
      });
    }
    // Do not show action sheet on tap; use long-press instead
  }

// Add a separate long-press handler for parent sites
  void _handleParentSiteLongPress(TmoSiteDataItems parentSite) {
    int index = siteItemList.indexWhere((site) => site.tmoSiteId == parentSite.tmoSiteId);
    if (index != -1) {
      _deleteEditItemSheet(context, index, isChildSite: false);
    }
  }

  // Handle child site tap
  void _handleChildSiteTap(TmoSiteDataItems childSite) {
    // Find the index of this child site in the original siteItemList for action sheet
    int index = siteItemList.indexWhere((site) => site.tmoSiteId == childSite.tmoSiteId);
    _deleteEditItemSheet(context, index, isChildSite: true);
  }

  // Modified action sheet to handle both parent and child sites
  void _deleteEditItemSheet(BuildContext context1, int index, {required bool isChildSite}) {
    bool isMainSite = !isChildSite && siteItemList[index].parentSiteId == null;
    bool isDraft= siteItemList[index].isDraft??false;
    if(!isDraft){
      if(siteItemList[index].statusType?.toLowerCase()!="active"){
        isDraft=true;
      }
    }


    showCupertinoModalPopup(
      context: context,
      builder: (BuildContext context) => CupertinoActionSheet(
        title: Text('selected_item_options'.tr()),
        actions: <CupertinoActionSheetAction>[
          // Edit option
          CupertinoActionSheetAction(
            onPressed: () {
              Navigator.pop(context);
              if(isDraft){
                checkAccessPlan(index);
              }else{
                editData(index);
              }

            },
            child: Text('edit'.tr()),
          ),

          // Pause option (conditional)
          if (siteItemList[index].statusType != "Paused")
            CupertinoActionSheetAction(
              onPressed: () {
                Navigator.pop(context);
                pauseSitePopUp(index);
              },
              child: Text('site_crt_btn_text_pause'.tr()),
            ),

          // Create New Version option (ONLY for main sites)
          if (isMainSite)
            CupertinoActionSheetAction(
              onPressed: () {
                Navigator.pop(context);
                duplicateSitePopUp(index, context1);
              },
              child: Text('Create a new version'.tr()),
            ),

          // Delete option
          CupertinoActionSheetAction(
            onPressed: () {
              Navigator.pop(context);
              deletePopUp(index, context1);
            },
            isDestructiveAction: true,
            child: Text('delete'.tr()),
          ),
        ].whereType<CupertinoActionSheetAction>().toList(),
        cancelButton: CupertinoActionSheetAction(
          onPressed: () {
            Navigator.pop(context);
          },
          child: Text('cancel'.tr()),
        ),
      ),
    );
  }
  editData(int index) async {
    var data = await context.pushNamed(SiteCreateViewScreen.name,
        queryParameters: {"siteId": siteItemList[index].tmoSiteId.toString()},
        extra: siteItemList[index]);
    print("Edit clicked");
  }

  checkAccessPlan(int index) {
    context.read<SiteItemBloc>().add(CheckAccessPlanEvent(index));
  }


  deletePopUp(int index, BuildContext context1) {
    return showCupertinoDialog(
      context: context,
      builder: (context) => CupertinoAlertDialog(
        title: Text('delete_item_heading'.tr()),
        content: Text('delete_item_description'.tr()),
        actions: <Widget>[
          CupertinoDialogAction(
            child: Text('cancel'.tr()),
            onPressed: () => Navigator.of(context).pop(),
          ),
          CupertinoDialogAction(
            isDestructiveAction: true,
            onPressed: () {
              context1.read<SiteItemBloc>().add(SiteDeleteDataEvent(
                  siteItemList[index].tmoSiteId.toString()));
              siteItemList.removeAt(index);
              _organizeSitesHierarchically(); // Reorganize after deletion
              Navigator.of(context).pop();
            },
            child: Text('delete'.tr()),
          ),
        ],
      ),
    );
  }

  duplicateSitePopUp(int index, BuildContext context1) {
    return showCupertinoDialog(
      context: context,
      builder: (context) => CupertinoAlertDialog(
        title: Text('Create a new version'.tr()),
        content: Text('Are you sure you want to Create a new version of this site?'.tr()),
        actions: [
          CupertinoDialogAction(
            textStyle: Theme.of(context).textTheme.titleSmall?.copyWith(
                color: Colors.blue, fontSize: 16, fontWeight: FontWeight.w600),
            child: Text('cancel'.tr()),
            onPressed: () => Navigator.of(context).pop(),
          ),
          CupertinoDialogAction(
            textStyle: Theme.of(context).textTheme.titleSmall?.copyWith(
                color: Colors.blue, fontSize: 16, fontWeight: FontWeight.w600),
            onPressed: () async {
              Navigator.of(context).pop();

              List<Map<String, String>> data = [];
              data.add({"siteId": siteItemList[index].tmoSiteId.toString()});
              data.add({"content_type": siteItemList[index].contentType??""});
              data.add({"isChildSite": siteItemList[index].isChildSite!? "true" : "false"});
              context.pushNamed(SiteDuplicateContentIntendedViewScreen.name,extra: data);
            },
            child: Text('Create Version'.tr()),
          ),
        ],
      ),
    );
  }

  pauseSitePopUp(int  index) {
    return showCupertinoDialog(
      context: context,
      builder: (context) => CupertinoAlertDialog(
        title: Text('pause_site'.tr()),
        content: Text('are_you_sure_you_want_to_pause_this_site'.tr()),
        actions: <Widget>[
          CupertinoDialogAction(
            child: Text('cancel'.tr()),
            onPressed: () => Navigator.of(context).pop(),
          ),
          CupertinoDialogAction(
            onPressed: () {
              pauseSite(index);
              Navigator.of(context).pop();
            },
            child: Text('pause'.tr()),
          ),
        ],
      ),
    );
  }

  void _loadMoreData() {
    context.read<SiteItemBloc>().currentPage += 1;
    context.read<SiteItemBloc>().add(const SiteListGetDataEvent());
    setState(() {
      isLoadingMore = true;
    });
  }

  void createDuplicate(int index) {
    context.read<SiteItemBloc>().add(DuplicateSiteDataEvent(siteItemList[index].tmoSiteId.toString()));
  }

  void pauseSite(int index) {
    print(siteItemList[index].tmoSiteId);
    print(siteItemList[index].adultPrice);
    print(siteItemList[index].childPrice);
    print(siteItemList[index].isFree);

    context.read<SiteItemBloc>().add(SitUpdateStatusDataEvent(
      id: siteItemList[index].tmoSiteId.toString(),
      adultPrice: 0,
      childPrice: 0,
      isFree: siteItemList[index].isFree ?? false,
    ));
  }

  void _showCupertinoDialog() {
    showCupertinoDialog(
      context: context,
      builder: (BuildContext context) {
        return CupertinoAlertDialog(
          title: Text("update_site_content".tr()),
          content: Text("please_update_description_text_and_audio".tr()),
          actions: [
            Center(
              child: CupertinoDialogAction(
                onPressed: () {
                  siteListApiCall();
                  Navigator.of(context).pop();
                },
                child: Text("text_ok".tr()),
              ),
            ),
          ],
        );
      },
    );
  }

  void siteListApiCall() {
    context.read<SiteItemBloc>().currentPage = 1;
    context.read<SiteItemBloc>().add(const SiteListGetDataEvent());
  }
}

Widget buildSortableRow(BuildContext context) {
  Widget sortableItem(String label) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Padding(
          padding: const EdgeInsets.only(top: 4.0),
          child: Text(
            label,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.labelSmall,
          ),
        ),
        const Stack(
          alignment: Alignment.center,
          children: [
            Icon(
              Icons.arrow_drop_up_rounded,
              size: 30,
              color: Colors.grey,
            ),
            Positioned(
              top: 8,
              child: Icon(
                Icons.arrow_drop_down_rounded,
                size: 30,
                color: Colors.grey,
              ),
            ),
          ],
        ),
      ],
    );
  }

  return Row(
    children: [
      SizedBox(
        width: MediaQuery.sizeOf(context).width * 0.45,
        child: Center(
          child: InkWell(
              onTap: () {
                context.read<SiteItemBloc>().totalPage = 1;
                context.read<SiteItemBloc>().currentPage = 1;
                context.read<SiteItemBloc>().sortOrder = context.read<SiteItemBloc>().sortBy != "photo_album_name" ? "asc"
                    : context.read<SiteItemBloc>().sortOrder == "asc" ? "desc" : "asc";
                context.read<SiteItemBloc>().sortBy = "photo_album_name";
                context.read<SiteItemBloc>().add(const SiteListGetDataEvent());
              },
              child: sortableItem("Site")),
        ),
      ),
      SizedBox(
        width: MediaQuery.sizeOf(context).width * 0.55,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            InkWell(
                onTap: () {
                  context.read<SiteItemBloc>().totalPage = 1;
                  context.read<SiteItemBloc>().currentPage = 1;
                  context.read<SiteItemBloc>().sortOrder =
                  context.read<SiteItemBloc>().sortBy != "statusType"
                      ? "asc"
                      : context.read<SiteItemBloc>().sortOrder == "asc"
                      ? "desc"
                      : "asc";
                  context.read<SiteItemBloc>().sortBy = "statusType";
                  context.read<SiteItemBloc>().add(const SiteListGetDataEvent());
                },
                child: sortableItem("Status")),
            InkWell(
                onTap: () {
                  context.read<SiteItemBloc>().totalPage = 1;
                  context.read<SiteItemBloc>().currentPage = 1;
                  context.read<SiteItemBloc>().sortOrder =
                  context.read<SiteItemBloc>().sortBy != "created_at"
                      ? "asc"
                      : context.read<SiteItemBloc>().sortOrder == "asc"
                      ? "desc"
                      : "asc";
                  context.read<SiteItemBloc>().sortBy = "created_at";
                  context.read<SiteItemBloc>().add(const SiteListGetDataEvent());
                },
                child: sortableItem("Date")),
          ],
        ),
      ),
    ],
  );
}

// Modified widget for site row with expand/collapse icon
Widget siteItemRowWithExpandIcon(String itemName, String status, bool isDraft, String date,
    String? imagePath, Color statusColor, String itemStatusType, context,
    {required bool hasChildren, required bool isExpanded, required bool isParent}) {
  final bool isLightMode = Theme.of(context).brightness == Brightness.light;

  Widget statusWidget() {
    print("Status: ${status}");
    print(" status--->> $status");
    if (isDraft) {
      status = "Draft";
      statusColor = HexColor.fromHex("#F5E4A8");
    } else if (itemStatusType == "IN") {
      print("Under In Status");
      statusColor = HexColor.fromHex("#AEE7D6"); // Green
    } else if (itemStatusType == "OUT") {
      print("Under Out Status");
      statusColor = HexColor.fromHex("#EFB9BA"); // Red
    }  else {
      if (status == "Paused") {
        statusColor = HexColor.fromHex("#EFB9BA");
      } else if (status == "Active") {
        print(" status check--->> $status");
        statusColor = HexColor.fromHex("#AEE7D6");
      } else if (status == "Pending") {
        statusColor = HexColor.fromHex("#F5E4A8");
      }
    }
    return Container(
        padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 4),
        decoration: BoxDecoration(
          color: statusColor,
          borderRadius: BorderRadius.circular(5),
        ),
        child: Text(
          isDraft ? "Draft" : status,
          overflow: TextOverflow.ellipsis,
          maxLines: 1,
          style: Theme.of(context).textTheme.titleSmall?.copyWith(
              color: Colors.black, fontSize: 13, fontWeight: FontWeight.bold),
        ));
  }

  return Container(
    margin: const EdgeInsets.fromLTRB(0, 1, 0, 1),
    padding: const EdgeInsets.symmetric(vertical: 12),
    decoration: BoxDecoration(
      color: isLightMode
          ? HexColor.fromHex("#F0F0F0")
          : HexColor.fromHex("#202020"),
      border: isParent ? null : Border(
        left: BorderSide(
          color: Colors.grey.withOpacity(0.3),
          width: 2,
        ),
      ),
    ),
    child: Row(
      children: [
        const SizedBox(width: 8),
        // Item 1: Image, Name and Expand/Collapse Icon
        SizedBox(
          width: MediaQuery.sizeOf(context).width * 0.45,
          child: Row(
            children: [
              // Expand/Collapse icon for parent sites with children
              if (hasChildren && isParent)
                Icon(
                  isExpanded ? Icons.expand_less : Icons.expand_more,
                  color: Colors.blue,
                  size: 20,
                )
              else
                const SizedBox(width: 20), // Placeholder for alignment

              const SizedBox(width: 5),

              // Site image
              (imagePath! ?? "Error".tr()).endsWith('.glb')
                  ? SizedBox(
                width: 50,
                height: 50,
                child: ModelViewerWidget(
                    modelUrl: (imagePath ?? "Error".tr())),
              )
                  : Image.network(
                (imagePath ?? "Error".tr()),
                fit: BoxFit.cover,
                width: 40,
                height: 40,
                errorBuilder: (BuildContext context, Object exception,
                    StackTrace? stackTrace) {
                  return Image.asset(
                    'assets/status_image/no-image.png',
                    width: 40,
                    height: 40,
                    fit: BoxFit.cover,
                  );
                },
              ),
              const SizedBox(width: 10),

              // Site name with indentation for child sites
              Expanded(
                child: Padding(
                  padding: EdgeInsets.only(left: isParent ? 0 : 10), // Indent child sites
                  child: Text(
                    itemName,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      fontSize: 14,
                      fontWeight: isParent ? FontWeight.w600 : FontWeight.normal,
                      color: isParent ? null : Colors.grey[600],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),

        // Item 2: Status
        SizedBox(
          width: MediaQuery.sizeOf(context).width * 0.23,
          child: Center(child: status.isEmpty ? Container() : statusWidget()),
        ),

        // Item 3: Date
        SizedBox(
          width: MediaQuery.sizeOf(context).width * 0.23,
          child: Align(
            alignment: Alignment.centerRight,
            child: Padding(
              padding: const EdgeInsets.only(right: 4.0),
              child: Text(
                date,
                style: Theme.of(context).textTheme.titleSmall
                    ?.copyWith(fontSize: 13),
              ),
            ),
          ),
        ),
      ],
    ),
  );
}

// Keep the original siteItemRow for backward compatibility
Widget siteItemRow(String itemName, String status, bool isDraft, String date,
    String? imagePath, Color statusColor, String itemStatusType, context) {
  return siteItemRowWithExpandIcon(
    itemName, status, isDraft, date, imagePath, statusColor, itemStatusType, context,
    hasChildren: false, isExpanded: false, isParent: true,
  );
}