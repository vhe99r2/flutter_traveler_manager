import 'dart:core';
import 'dart:math';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:go_router/go_router.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:tmo_institution/core/error/failures.dart';
import 'package:tmo_institution/core/extension/color_code_extension.dart';
import 'package:tmo_institution/core/extension/number_extension.dart';
import 'package:tmo_institution/features/organization_dashboard/data/models/organization_dashboard/ItemStatus.dart';
import 'package:tmo_institution/features/organization_dashboard/data/models/organization_dashboard/OrganizationDashboardData.dart';
import 'package:tmo_institution/features/organization_dashboard/presentation/bloc/organization_dashboard_bloc.dart';
import 'package:tmo_institution/features/organization_dashboard/presentation/bloc/organization_dashboard_state.dart';
import 'package:tmo_institution/features/sites/site_item/presentation/pages/site_item_screen.dart';
import '../../../../../core/util/show_snackbar.dart';
import 'package:fl_chart/fl_chart.dart';

class OrganizationDashboardScreen extends StatefulWidget {
  const OrganizationDashboardScreen({super.key});

  static const String name = "Dashboard";

  @override
  State<OrganizationDashboardScreen> createState() =>
      _OrganizationDashboardScreenState();
}

class _OrganizationDashboardScreenState
    extends State<OrganizationDashboardScreen> {
  final ScrollController _scrollController = ScrollController();
  final GlobalKey _collectionSummaryKey = GlobalKey();
  final GlobalKey _subCollectionsSummaryKey = GlobalKey();
  final GlobalKey _visitorsSummaryKey = GlobalKey();
  final GlobalKey _itemsSummaryKey = GlobalKey();
  final GlobalKey _sitesSummaryKey = GlobalKey();
  OrganizationDashboardData? data;
  String selectedFilter = "Source";
  bool showFilterOptions = false;
  bool showChartPopup = false;
  bool showRatingPopup = false;
  bool showSubcollectionsPopup = false;
  bool showVisitorsPopup = false;
  final List<String> filterOptions = [
    "Acquisition method",
    "Category",
    "Condition",
    "Current location",
    "Items in/Items out",
    "Owner",
    "Source",
    "Subcollection"
  ];

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    _refreshDataWithCurrentFilter();
  }

  void _refreshDataWithCurrentFilter() {
    final apiFilterParam = _convertFilterToApiParam(selectedFilter);
    context.read<OrganizationDashboardBloc>().add(
          OrganizationDashboardListGetDataEvent(
            filterBy: apiFilterParam,
          ),
        );
  }

  void _handleFilterSelection(String newFilter) {
    setState(() {
      selectedFilter = newFilter;
      showFilterOptions = false;
    });
    _refreshDataWithCurrentFilter();
  }

  String _convertFilterToApiParam(String uiFilter) {
    switch (uiFilter.toLowerCase()) {
      case "acquisition method":
        return "acquisition";
      case "category":
        return "category";
      case "condition":
        return "condition";
      case "current location":
        return "location";
      case "items in/items out":
        return "items";
      case "owner":
        return "owner";
      case "source":
        return "source";
      case "subcollection":
        return "subcollection";
      default:
        return "source";
    }
  }

  void _closeAllPopups() {
    setState(() {
      showChartPopup = false;
      showRatingPopup = false;
      showSubcollectionsPopup = false;
      showVisitorsPopup = false;
      showFilterOptions = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: _closeAllPopups,
      behavior: HitTestBehavior.opaque,
      child:
          BlocConsumer<OrganizationDashboardBloc, OrganizationDashboardState>(
        builder: (context, state) {
          EasyLoading.dismiss();
          if (state is OrganizationDashboardListLoading && data == null) {
            return _buildSkeletonView(context);
          } else if (state is OrganizationDashboardListSuccess) {
            data = state.response.data;
          } else if (state is DeleteItemListSuccess) {
            // showSnackBar(context, " Deleted Successfully");
          }
          return mainUi(context);
        },
        listener: (context, state) {
          if (state is OrganizationDashboardListFail) {
            try {
              if (state.failure is ExceptionFailure) {
                showSnackBar(context, state.failure.props.first.toString());
              } else if (state.failure is NetworkFailure) {
                showSnackBarNoInternet(context);
              } else if (state.failure is CacheFailure) {
                print(" CacheFailure no token");
              }else if(state.failure is AuthenticationFailure){
                showSnackBar(context, state.failure.props.first.toString());
                context.pop();
              }
            } catch (e) {
              print("Exception no token");
            }
          }
        },
      ),
    );
  }

  Widget _buildSkeletonView(BuildContext context) {
    return SafeArea(
        child: SingleChildScrollView(child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Row(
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
                            "Dashboard",
                            style: TextStyle(fontSize: 18),
                          )),
                    )),
              ],
            ),
            20.heightBox,
            Skeletonizer(
                child: Center(
                  child: Text(
                    "Organization Summary",
                    style: TextStyle(fontSize: 30),
                  ),
                )),
            const SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Skeletonizer(
                    child: Center(
                      child: Container(
                        height: 80,
                        width: MediaQuery.sizeOf(context).width / 2 - 24,
                        color: Colors.white,
                      ),
                    )),
                10.widthBox,
                Skeletonizer(
                    child: Center(
                      child: Container(
                        height: 80,
                        width: MediaQuery.sizeOf(context).width / 2 - 24,
                        color: Colors.white,
                      ),
                    )),
              ],
            ),
            const SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Skeletonizer(
                    child: Center(
                      child: Container(
                        height: 80,
                        width: MediaQuery.sizeOf(context).width / 2 - 24,
                        color: Colors.white,
                      ),
                    )),
                10.widthBox,
                Skeletonizer(
                    child: Center(
                      child: Container(
                        height: 80,
                        width: MediaQuery.sizeOf(context).width / 2 - 24,
                        color: Colors.white,
                      ),
                    )),
              ],
            ),
            20.heightBox,
            Padding(
              padding: EdgeInsets.only(left: 10),
              child: Skeletonizer(
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      "Collection Summary",
                      style: TextStyle(fontSize: 22),
                    ),
                  )),
            ),
            10.heightBox,
            Skeletonizer(
                child: Center(
                  child: Container(
                    height: MediaQuery.sizeOf(context).height * 0.5,
                    width: MediaQuery.sizeOf(context).width - 32,
                    color: Colors.white,
                  ),
                )),
          ],
        )),);
  }

  Widget mainUi(BuildContext context) {
    var isShowingLoading = context.read<OrganizationDashboardBloc>().totalPage >
        context.read<OrganizationDashboardBloc>().currentPage;
    return Scaffold(
      body: SafeArea(
        child: data != null
            ? Stack(
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildCustomHeader(context),
                      Expanded(
                        child: ListView.builder(
                          controller: _scrollController,
                          itemCount: (data?.recentActivity!.length ?? 0) + 1,
                          itemBuilder: (context, index) {
                            return Column(
                              children: [
                                if (index == 0)
                                  Padding(
                                    padding: const EdgeInsets.fromLTRB(16, 5, 16, 16),
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        _buildSummaryMainView(),
                                        _buildCollectionMainSummary(),
                                        Text(
                                            "label_org_dashboard_recent_activity".tr(),
                                            style: Theme.of(context).textTheme.titleSmall?.copyWith(
                                                    fontWeight: FontWeight.w600)),
                                        const SizedBox(height: 20),
                                        buildSortableRow(context)
                                      ],
                                    ),
                                  ),
                                if ((data?.recentActivity?.length ?? 0) > index)
                                  GestureDetector(
                                    onTap: () {},
                                    child: siteItemRow(
                                      data!.recentActivity?[index].name ?? "",
                                      data!.recentActivity![index].itemStatus ?? "",
                                      false,
                                      // isDraft parameter
                                      data!.recentActivity![index].createdAt!.substring(0, 10),
                                      // data!.recentActivity?[index].imageLink ?? "",
                                      (
                                          (data!.recentActivity?[index].thumbnail != null &&
                                              data!.recentActivity![index].thumbnail!.isNotEmpty)
                                              ? data!.recentActivity![index].thumbnail!
                                              : (data!.recentActivity?[index].imageLink ?? "")
                                      ),
                                      Colors.transparent,
                                      data!.recentActivity![index].itemStatusType ?? "",
                                      // statusColor
                                      context,
                                    ),
                                  ),
                              ],
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                  if (showFilterOptions) _buildFilterDropdown(context),
                  if (showChartPopup) _buildChartPopup(context),
                  if (showRatingPopup) _buildRatingPopup(context),
                  if (showSubcollectionsPopup)
                    _buildSubcollectionsPopup(context),
                  if (showVisitorsPopup) _buildVisitorsPopup(context),
                ],
              )
            : Container(),
      ),
    );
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
        ],
      );
    }

    //TODO change here for sorting
    return Row(
      children: [
        SizedBox(
          width: (MediaQuery.sizeOf(context).width - 32) * 0.45,
          child: Center(
            child: InkWell(onTap: () {}, child: sortableItem("Item")),
          ),
        ),
        SizedBox(
          width: (MediaQuery.sizeOf(context).width - 32) * 0.55,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              InkWell(onTap: () {}, child: sortableItem("Item status")),
              InkWell(onTap: () {}, child: sortableItem("Date")),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildCollectionMainSummary() {
    final bool isLightMode = Theme.of(context).brightness == Brightness.light;
    final items = data?.itemStatus ?? [];
    final totalItems = _calculateTotalItems(items);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 20),
        Text(
          "label_org_dashboard_collection_summary".tr(),
          style: Theme.of(context)
              .textTheme
              .titleSmall
              ?.copyWith(fontWeight: FontWeight.w600),
        ),
        const SizedBox(height: 10),
        Stack(
          children: [
            Container(
              padding: const EdgeInsets.fromLTRB(12, 0, 12, 12),
              decoration: BoxDecoration(
                color: isLightMode
                    ? HexColor.fromHex("#F0F0F0")
                    : HexColor.fromHex("#202020"),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Items by $selectedFilter",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      IconButton(
                        icon: Icon(Icons.tune_rounded, size: 20, weight: 900),
                        onPressed: () {
                          _closeAllPopups();
                          setState(() {
                            showFilterOptions = true;
                          });
                        },
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  SizedBox(
                    height: 150,
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        PieChart(
                          PieChartData(
                            sectionsSpace: 0,
                            centerSpaceRadius: 60,
                            sections: _buildPieSections(items),
                          ),
                        ),
                        Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              "$totalItems",
                              style: TextStyle(
                                fontSize: 40,
                                fontWeight: FontWeight.bold,
                                color: Theme.of(context).brightness ==
                                        Brightness.dark
                                    ? Colors.white
                                    : Colors.black,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                  ..._buildLineChartWithLabels(items),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),
      ],
    );
  }

  List<PieChartSectionData> _buildPieSections(List<ItemsByEntity> items) {
    if (items.isEmpty || items.every((item) => (item.percentage ?? 0) == 0)) {
      return [
        PieChartSectionData(
          value: 60,
          color: Colors.grey,
          radius: 30,
          title: '',
        )
      ];
    }

    final colors = [
      Colors.red,
      Colors.blue,
      Colors.green,
      Colors.orange,
      Colors.purple,
      Colors.teal,
      Colors.pink,
      Colors.indigo,
      Colors.lightBlue,
      Colors.yellow
    ];

    return items.asMap().entries.map((entry) {
      final index = entry.key;
      final item = entry.value;
      return PieChartSectionData(
        value: (item.percentage ?? 0).toDouble(),
        color: colors[index % colors.length],
        radius: 30,
        title: '',
      );
    }).toList();
  }

  Widget _buildSummaryMainView() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "label_org_dashboard_org_summary".tr(),
          style: Theme.of(context)
              .textTheme
              .titleSmall
              ?.copyWith(fontWeight: FontWeight.w600),
        ),
        const SizedBox(height: 20),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            _buildSummaryView(
              "${data?.collectionCount ?? 0}",
              "label_org_dashboard_items".tr(),
              context,
              key: _itemsSummaryKey,
              onTap: () {
                setState(() {
                  if (showChartPopup) {
                    // If chart popup is already open, close it
                    showChartPopup = false;
                  } else {
                    // Close all other popups and open chart popup
                    _closeAllPopups();
                    showChartPopup = true;
                  }
                });
              },
            ),
            _buildSummaryView(
              "${data?.tmoSiteCount ?? 0}",
              "label_org_dashboard_sites".tr(),
              context,
              key: _sitesSummaryKey,
              onTap: () {
                setState(() {
                  if (showRatingPopup) {
                    // If rating popup is already open, close it
                    showRatingPopup = false;
                  } else {
                    // Close all other popups and open rating popup
                    _closeAllPopups();
                    showRatingPopup = true;
                  }
                });
              },
            ),
          ],
        ),
        const SizedBox(height: 16),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            _buildSummaryView(
              "${data?.subCollectionCount ?? 0}",
              "label_org_data_arr_subcollection".tr(),
              context,
              key: _subCollectionsSummaryKey,
              onTap: () {
                setState(() {
                  if (showSubcollectionsPopup) {
                    // If subcollections popup is already open, close it
                    showSubcollectionsPopup = false;
                  } else {
                    // Close all other popups and open subcollections popup
                    _closeAllPopups();
                    showSubcollectionsPopup = true;
                  }
                });
              },
            ),
            _buildSummaryView(
              "${data?.tmoSiteViewerCount ?? 0}",
              "label_org_dashboard_site_visitors".tr(),
              context,
              key: _visitorsSummaryKey,
              onTap: () {
                setState(() {
                  if (showVisitorsPopup) {
                    // If visitors popup is already open, close it
                    showVisitorsPopup = false;
                  } else {
                    // Close all other popups and open visitors popup
                    _closeAllPopups();
                    showVisitorsPopup = true;
                  }
                });
              },
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildSummaryView(
    String number,
    String title,
    BuildContext context, {
    VoidCallback? onTap,
    Key? key,
  }) {
    final bool isLightMode = Theme.of(context).brightness == Brightness.light;
    final Color titleColor =
        Theme.of(context).textTheme.labelSmall?.color ?? Colors.black;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        key: key,
        width: MediaQuery.of(context).size.width / 2 - 24,
        padding: const EdgeInsets.fromLTRB(0, 12, 0, 5),
        decoration: BoxDecoration(
          color: isLightMode
              ? HexColor.fromHex("#F0F0F0")
              : HexColor.fromHex("#202020"),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              number,
              style: Theme.of(context)
                  .textTheme
                  .titleSmall
                  ?.copyWith(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            Text(
              title,
              style: Theme.of(context)
                  .textTheme
                  .labelSmall
                  ?.copyWith(fontSize: 12, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 6),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                3,
                (index) => Container(
                  margin: const EdgeInsets.symmetric(horizontal: 2),
                  width: 6,
                  height: 6,
                  decoration: BoxDecoration(
                    color: titleColor,
                    shape: BoxShape.circle,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  num _calculateTotalItems(List<ItemsByEntity> items) {
    return items.fold(0, (sum, item) => sum + (item.total ?? 0));
  }

  List<Widget> _buildLineChartWithLabels(List<ItemsByEntity> items) {
    if (items.isEmpty) {
      return [
        SizedBox(
          height: 100,
          child: Center(child: Text("data_unavailable_txt".tr())),
        ),
      ];
    }

    final colors = [
      Colors.red,
      Colors.blue,
      Colors.green,
      Colors.orange,
      Colors.purple,
      Colors.teal,
      Colors.pink,
      Colors.indigo,
    ];

    return items.asMap().entries.map((entry) {
      final index = entry.key;
      final item = entry.value;
      final percentage = item.percentage ?? 0;
      final total = item.total ?? 0;

      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 4.0),
        child: Row(
          children: [
            SizedBox(
              width: 100,
              child: Text(
                item.name ?? "unknown".tr(),
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            Expanded(
              child: Container(
                height: 8,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  color: Colors.grey[500],
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: LinearProgressIndicator(
                    value: percentage / 100,
                    backgroundColor: Colors.transparent,
                    valueColor: AlwaysStoppedAnimation<Color>(
                      percentage > 0
                          ? colors[index % colors.length]
                          : Colors.grey[700]!,
                    ),
                  ),
                ),
              ),
            ),
            SizedBox(
              width: 50,
              child: Text(
                "$total",
                textAlign: TextAlign.right,
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      );
    }).toList();
  }

  Widget _buildCustomHeader(BuildContext context) {
    return SizedBox(
      height: 54,
      child: Stack(
        children: [
          SizedBox(
            width: 80,
            child: TextButton(
              onPressed: () => Navigator.pop(context),
              child: Stack(
                alignment: Alignment.centerLeft,
                children: [
                  Positioned(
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
                      style: TextStyle(
                        color: Colors.blue,
                        fontSize: 18,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          Center(
            child: Text(
              "label_array_dashboard".tr(),
              style: Theme.of(context)
                  .textTheme
                  .bodyMedium
                  ?.copyWith(fontWeight: FontWeight.w600),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRatingPopup(BuildContext context) {
    final double rating = data?.avgSiteRatings?.toDouble() ?? 0.0;
    final RenderBox? renderBox =
        _sitesSummaryKey.currentContext?.findRenderObject() as RenderBox?;
    final position = renderBox?.localToGlobal(Offset.zero);
    final size = renderBox?.size;

    double leftPosition = (position?.dx ?? 0) + (size?.width ?? 0) - 320 - 25;
    double topPosition = (position?.dy ?? 0) + (size?.height ?? 0) - 40;

    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    if (leftPosition < 0) leftPosition = 10;
    if (topPosition + 180 > screenHeight) topPosition = screenHeight - 180;

    return Positioned(
      left: leftPosition,
      top: topPosition,
      child: Material(
        color: Colors.transparent,
        child: CustomPaint(
            painter: PopupPainter(
              color: isDark ? Colors.grey[800]! : Colors.white,
              isStarRating: true,
            ),
            child: Stack(children: [
              Container(
                width: 320,
                height: 300,
                padding: const EdgeInsets.fromLTRB(20, 36, 20, 16),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        "average_site_rating".tr(),
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: isDark ? Colors.white : Colors.black,
                        ),
                      ),
                    ),
                    Column(
                      children: [
                        _buildStarRating(rating, context),
                        const SizedBox(height: 20),
                        Text(
                          rating.toStringAsFixed(1),
                          style: TextStyle(
                            fontSize: 48,
                            fontWeight: FontWeight.bold,
                            color: isDark ? Colors.white : Colors.black,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 1),
                  ],
                ),
              ),
              Positioned(
                top: 10,
                right: 0,
                child: IconButton(
                  icon: Icon(Icons.close, size: 20),
                  onPressed: () => setState(() => showRatingPopup = false),
                ),
              )
            ])),
      ),
    );
  }

  Widget _buildFilterDropdown(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Positioned(
      top: 300,
      right: 16,
      child: Material(
        elevation: 4,
        borderRadius: BorderRadius.circular(8),
        color: Theme.of(context).brightness == Brightness.dark
            ? Colors.grey[800]!
            : Colors.white,
        child: Container(
          width: MediaQuery.of(context).size.width * 0.5,
          height: MediaQuery.of(context).size.height * 0.4,
          decoration: BoxDecoration(
            // color: Theme.of(context).cardColor,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                child: Text(
                  "show_items_by".tr(),
                  style: Theme.of(context).textTheme.labelLarge?.copyWith(
                        fontWeight: FontWeight.w900,
                        fontSize: 14,
                      ),
                ),
              ),
              Expanded(
                child: ListView.builder(
                  shrinkWrap: true,
                  itemCount: filterOptions.length,
                  itemBuilder: (context, index) {
                    return Column(
                      children: [
                        ListTile(
                          dense: true,
                          visualDensity: VisualDensity.compact,
                          contentPadding:
                              const EdgeInsets.symmetric(horizontal: 10),
                          title: Text(
                            filterOptions[index],
                            style: Theme.of(context)
                                .textTheme
                                .bodyMedium
                                ?.copyWith(
                                  fontWeight: FontWeight.w600,
                                  fontSize: 12,
                                  color:
                                      isDark ? Colors.white : Colors.grey[600],
                                ),
                          ),
                          onTap: () =>
                              _handleFilterSelection(filterOptions[index]),
                        ),
                        if (index < filterOptions.length - 1)
                          Divider(
                            height: 0,
                            thickness: 1,
                            color: isDark ? Colors.grey[700] : Colors.grey[300],
                          ),
                      ],
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStarRating(double rating, BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(5, (index) {
        double fillAmount = (rating - index).clamp(0, 1);

        return Stack(
          children: [
            Icon(
              Icons.star,
              color: isDark ? Colors.grey[700] : Colors.grey[300],
              size: 48,
            ),
            ClipRect(
              clipper: _StarClipper(fillAmount),
              child: Icon(
                Icons.star,
                color: Colors.yellow[200],
                size: 48,
              ),
            ),
            Icon(
              Icons.star_border,
              color: isDark ? Colors.white : Colors.black,
              size: 48,
            ),
          ],
        );
      }),
    );
  }

  Widget _buildChartPopup(BuildContext context) {
    final graphData = data?.collectionGraphData ?? {};
    final List<FlSpot> spots = [
      FlSpot(0, (graphData['Jan'] ?? 0).toDouble()),
      FlSpot(1, (graphData['Feb'] ?? 0).toDouble()),
      FlSpot(2, (graphData['Mar'] ?? 0).toDouble()),
      FlSpot(3, (graphData['Apr'] ?? 0).toDouble()),
      FlSpot(4, (graphData['May'] ?? 0).toDouble()),
      FlSpot(5, (graphData['Jun'] ?? 0).toDouble()),
      FlSpot(6, (graphData['Jul'] ?? 0).toDouble()),
      FlSpot(7, (graphData['Aug'] ?? 0).toDouble()),
      FlSpot(8, (graphData['Sep'] ?? 0).toDouble()),
      FlSpot(9, (graphData['Oct'] ?? 0).toDouble()),
      FlSpot(10, (graphData['Nov'] ?? 0).toDouble()),
      FlSpot(11, (graphData['Dec'] ?? 0).toDouble()),
    ];

    return _buildGenericChartPopup(
      context,
      _itemsSummaryKey,
      "Items by Month",
      spots,
      Colors.blue,
    );
  }

  Widget _buildSubcollectionsPopup(BuildContext context) {
    final graphData = data?.subCollectionGraphData ?? {};
    final List<FlSpot> spots = [
      FlSpot(0, (graphData['Jan'] ?? 0).toDouble()),
      FlSpot(1, (graphData['Feb'] ?? 0).toDouble()),
      FlSpot(2, (graphData['Mar'] ?? 0).toDouble()),
      FlSpot(3, (graphData['Apr'] ?? 0).toDouble()),
      FlSpot(4, (graphData['May'] ?? 0).toDouble()),
      FlSpot(5, (graphData['Jun'] ?? 0).toDouble()),
      FlSpot(6, (graphData['Jul'] ?? 0).toDouble()),
      FlSpot(7, (graphData['Aug'] ?? 0).toDouble()),
      FlSpot(8, (graphData['Sep'] ?? 0).toDouble()),
      FlSpot(9, (graphData['Oct'] ?? 0).toDouble()),
      FlSpot(10, (graphData['Nov'] ?? 0).toDouble()),
      FlSpot(11, (graphData['Dec'] ?? 0).toDouble()),
    ];

    return _buildGenericChartPopup(
      context,
      _subCollectionsSummaryKey,
      "Subcollections by Month",
      spots,
      Colors.green, // Different color for subcollections
    );
  }

  Widget _buildVisitorsPopup(BuildContext context) {
    final graphData = data?.visitorsGraphData ?? {};
    final List<FlSpot> spots = [
      FlSpot(0, (graphData['Jan'] ?? 0).toDouble()),
      FlSpot(1, (graphData['Feb'] ?? 0).toDouble()),
      FlSpot(2, (graphData['Mar'] ?? 0).toDouble()),
      FlSpot(3, (graphData['Apr'] ?? 0).toDouble()),
      FlSpot(4, (graphData['May'] ?? 0).toDouble()),
      FlSpot(5, (graphData['Jun'] ?? 0).toDouble()),
      FlSpot(6, (graphData['Jul'] ?? 0).toDouble()),
      FlSpot(7, (graphData['Aug'] ?? 0).toDouble()),
      FlSpot(8, (graphData['Sep'] ?? 0).toDouble()),
      FlSpot(9, (graphData['Oct'] ?? 0).toDouble()),
      FlSpot(10, (graphData['Nov'] ?? 0).toDouble()),
      FlSpot(11, (graphData['Dec'] ?? 0).toDouble()),
    ];

    final maxY = spots.fold(0.0, (max, spot) => max > spot.y ? max : spot.y);
    final adjustedMaxY =
        (maxY * 1.2).ceilToDouble().clamp(4.0, double.infinity);

    final RenderBox? renderBox =
        _visitorsSummaryKey.currentContext?.findRenderObject() as RenderBox?;
    final position = renderBox?.localToGlobal(Offset.zero);
    final size = renderBox?.size;

    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    // Position popup aligned to the right of the target widget
    double leftPosition = (position?.dx ?? 0) + (size?.width ?? 0) - 320 - 25;
    double topPosition = (position?.dy ?? 0) + (size?.height ?? 0) - 40;

    if (leftPosition < 0) leftPosition = 10;
    if (topPosition + 350 > screenHeight) topPosition = screenHeight - 350;

    return Positioned(
      left: leftPosition,
      top: topPosition,
      child: Material(
        color: Colors.transparent,
        child: CustomPaint(
            painter: PopupPainter(
              color: Theme.of(context).brightness == Brightness.dark
                  ? Colors.grey[800]!
                  : Colors.white,
              isVisitor: true,
            ),
            child: Stack(children: [
              Container(
                width: 320,
                padding: const EdgeInsets.fromLTRB(12, 20, 12, 12),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    10.heightBox,
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        "visitors_by_month".tr(),
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    SizedBox(
                      height: 300,
                      child: LayoutBuilder(
                        builder: (context, constraints) {
                          final chartWidth = constraints.maxWidth;
                          final chartHeight = 300;

                          return Stack(
                            children: [
                              LineChart(
                                LineChartData(
                                  minY: 0,
                                  maxY: adjustedMaxY,
                                  minX: -0.5,
                                  maxX: 11.5,
                                  clipData: FlClipData.all(),
                                  titlesData: FlTitlesData(
                                    bottomTitles: AxisTitles(
                                      sideTitles: SideTitles(
                                        showTitles: true,
                                        getTitlesWidget: (value, meta) {
                                          const months = [
                                            'J',
                                            'F',
                                            'M',
                                            'A',
                                            'M',
                                            'J',
                                            'J',
                                            'A',
                                            'S',
                                            'O',
                                            'N',
                                            'D'
                                          ];
                                          if (value.toInt() != value)
                                            return const SizedBox.shrink();
                                          return Padding(
                                            padding:
                                                const EdgeInsets.only(top: 4.0),
                                            child: Text(
                                              months[value.toInt()],
                                              style: const TextStyle(
                                                fontSize: 10,
                                                fontWeight: FontWeight.bold,
                                              ),
                                            ),
                                          );
                                        },
                                        interval: 1,
                                        reservedSize: 28,
                                      ),
                                    ),
                                    leftTitles: AxisTitles(
                                      sideTitles: SideTitles(showTitles: false),
                                    ),
                                    rightTitles: AxisTitles(
                                      sideTitles: SideTitles(showTitles: false),
                                    ),
                                    topTitles: AxisTitles(
                                      sideTitles: SideTitles(showTitles: false),
                                    ),
                                  ),
                                  gridData: FlGridData(
                                    show: true,
                                    drawVerticalLine: false,
                                    horizontalInterval:
                                        adjustedMaxY > 10 ? 2 : 1,
                                    getDrawingHorizontalLine: (value) => FlLine(
                                      color: Colors.grey.withOpacity(0.3),
                                      strokeWidth: 1,
                                    ),
                                  ),
                                  borderData: FlBorderData(show: false),
                                  lineBarsData: [
                                    LineChartBarData(
                                      isCurved: false,
                                      color: Colors.purple,
                                      barWidth: 3,
                                      spots: spots,
                                      dotData: FlDotData(show: false),
                                      // Removed dot circles
                                      belowBarData: BarAreaData(show: false),
                                    ),
                                  ],
                                  lineTouchData: LineTouchData(enabled: false),
                                ),
                              ),
                              ...spots.map((spot) {
                                if (spot.y == 0) return const SizedBox.shrink();

                                final x = (chartWidth / 11.5) * spot.x;
                                final y = chartHeight -
                                    (spot.y / adjustedMaxY * chartHeight);

                                return Positioned(
                                  left: x,
                                  top: y - 20,
                                  child: Container(
                                    padding: const EdgeInsets.all(2),
                                    decoration: BoxDecoration(
                                      color: Theme.of(context)
                                          .cardColor
                                          .withOpacity(0.9),
                                      // Light background for dark mode
                                      borderRadius: BorderRadius.circular(4),
                                    ),
                                    child: Text(
                                      spot.y.toInt().toString(),
                                      style: TextStyle(
                                        fontSize: 10,
                                        fontWeight: FontWeight.bold,
                                        color: Theme.of(context)
                                            .textTheme
                                            .bodyMedium
                                            ?.color, // Text color based on theme
                                      ),
                                    ),
                                  ),
                                );
                              }).toList(),
                            ],
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
              Positioned(
                top: 10,
                right: 0,
                child: IconButton(
                  icon: Icon(Icons.close, size: 20),
                  onPressed: () => setState(() => showVisitorsPopup = false),
                ),
              ),
            ])),
      ),
    );
  }

  Widget _buildGenericChartPopup(
    BuildContext context,
    GlobalKey key,
    String title,
    List<FlSpot> spots,
    Color lineColor,
  ) {
    final maxY = spots.fold(0.0, (max, spot) => max > spot.y ? max : spot.y);
    final roundedMaxY = (maxY * 1.2).ceilToDouble();
    final adjustedMaxY = (roundedMaxY < 4 ? 4 : roundedMaxY).toDouble();

    final RenderBox? renderBox =
        key.currentContext?.findRenderObject() as RenderBox?;
    final position = renderBox?.localToGlobal(Offset.zero);
    final size = renderBox?.size;

    double leftPosition = (position?.dx ?? 0) + (size?.width ?? 0) / 2 - 160;
    double topPosition = (position?.dy ?? 0) + (size?.height ?? 0) - 40;

    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    if (leftPosition + 320 > screenWidth) leftPosition = screenWidth - 320;
    if (leftPosition < 0) leftPosition = 0;
    if (topPosition + 350 > screenHeight) topPosition = screenHeight - 350;

    return Positioned(
      left: leftPosition + 20,
      top: topPosition,
      child: Material(
        color: Colors.transparent,
        child: CustomPaint(
            painter: PopupPainter(
              color: Theme.of(context).brightness == Brightness.dark
                  ? Colors.grey[800]!
                  : Colors.white,
            ),
            child: Stack(children: [
              Container(
                width: 320,
                padding: const EdgeInsets.fromLTRB(12, 20, 12, 12),
                // Room for arrow
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    10.heightBox,
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        title,
                        style:
                            Theme.of(context).textTheme.titleMedium?.copyWith(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 14,
                                ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    SizedBox(
                      height: 300,
                      child: LayoutBuilder(
                        builder: (context, constraints) {
                          final chartWidth = constraints.maxWidth;
                          final chartHeight = 300;

                          return Stack(
                            children: [
                              LineChart(
                                LineChartData(
                                  minY: 0,
                                  maxY: adjustedMaxY,
                                  minX: -0.5,
                                  maxX: 11.5,
                                  clipData: FlClipData.all(),
                                  titlesData: FlTitlesData(
                                    bottomTitles: AxisTitles(
                                      sideTitles: SideTitles(
                                        showTitles: true,
                                        getTitlesWidget: (value, meta) {
                                          const months = [
                                            'J',
                                            'F',
                                            'M',
                                            'A',
                                            'M',
                                            'J',
                                            'J',
                                            'A',
                                            'S',
                                            'O',
                                            'N',
                                            'D'
                                          ];
                                          if (value.toInt() != value) {
                                            return const SizedBox.shrink();
                                          }
                                          return Padding(
                                            padding:
                                                const EdgeInsets.only(top: 4.0),
                                            child: Text(
                                              months[value.toInt()],
                                              style: Theme.of(context)
                                                  .textTheme
                                                  .labelSmall
                                                  ?.copyWith(
                                                    fontSize: 10,
                                                    fontWeight: FontWeight.bold,
                                                  ),
                                            ),
                                          );
                                        },
                                        interval: 1,
                                        reservedSize: 28,
                                      ),
                                    ),
                                    leftTitles: AxisTitles(
                                        sideTitles:
                                            SideTitles(showTitles: false)),
                                    rightTitles: AxisTitles(
                                        sideTitles:
                                            SideTitles(showTitles: false)),
                                    topTitles: AxisTitles(
                                        sideTitles:
                                            SideTitles(showTitles: false)),
                                  ),
                                  gridData: FlGridData(
                                    show: true,
                                    drawVerticalLine: false,
                                    horizontalInterval:
                                        adjustedMaxY > 10 ? 2 : 1,
                                    getDrawingHorizontalLine: (value) => FlLine(
                                      color: Colors.grey.withOpacity(0.3),
                                      strokeWidth: 1,
                                    ),
                                  ),
                                  borderData: FlBorderData(show: false),
                                  lineBarsData: [
                                    LineChartBarData(
                                      isCurved: false,
                                      color: lineColor,
                                      barWidth: 3,
                                      spots: spots,
                                      dotData: FlDotData(show: false),
                                      belowBarData: BarAreaData(show: false),
                                    ),
                                  ],
                                  lineTouchData: LineTouchData(enabled: false),
                                ),
                              ),
                              ...spots.map((spot) {
                                if (spot.y == 0) return const SizedBox.shrink();

                                final x = (chartWidth / 11.5) * spot.x;
                                final y = chartHeight -
                                    (spot.y / adjustedMaxY * chartHeight);

                                return Positioned(
                                  left: x,
                                  top: y - 20,
                                  child: Container(
                                    padding: const EdgeInsets.all(2),
                                    decoration: BoxDecoration(
                                      color: Theme.of(context)
                                          .cardColor
                                          .withOpacity(0.9),
                                      borderRadius: BorderRadius.circular(4),
                                    ),
                                    child: Text(
                                      spot.y.toInt().toString(),
                                      style: TextStyle(
                                        fontSize: 10,
                                        fontWeight: FontWeight.bold,
                                        color: Theme.of(context)
                                            .textTheme
                                            .bodyMedium
                                            ?.color,
                                      ),
                                    ),
                                  ),
                                );
                              }).toList(),
                            ],
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
              Positioned(
                top: 10,
                right: 0,
                child: IconButton(
                  icon: Icon(Icons.close, size: 20),
                  onPressed: () => setState(() {
                    showChartPopup = false;
                    showSubcollectionsPopup = false;
                  }),
                ),
              ),
            ])),
      ),
    );
  }
}

class PopupPainter extends CustomPainter {
  final Color color;
  final Color borderColor;
  final double borderWidth;
  final bool isVisitor;
  final bool isStarRating;

  PopupPainter({
    required this.color,
    this.borderColor = Colors.black12,
    this.borderWidth = 1.0,
    this.isVisitor = false,
    this.isStarRating = false,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final fillPaint = Paint()
      ..color = color
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    final borderPaint = Paint()
      ..color = borderColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = borderWidth
      ..isAntiAlias = true;

    final path = Path();

    const arrowWidth = 30.0;
    const arrowHeight = 20.0;
    const radius = 12.0;

    final arrowX = isVisitor || isStarRating ? size.width - 80 : 80.0;

    // Start from top-left after arrow
    path.moveTo(radius, arrowHeight);
    path.lineTo(arrowX, arrowHeight);

    // Draw arrow (top side)
    path.lineTo(arrowX + arrowWidth / 2, 0);
    path.lineTo(arrowX + arrowWidth, arrowHeight);

    // Continue top-right
    path.lineTo(size.width - radius, arrowHeight);
    path.quadraticBezierTo(
        size.width, arrowHeight, size.width, arrowHeight + radius);

    // Right side
    path.lineTo(size.width, size.height - radius);
    path.quadraticBezierTo(
        size.width, size.height, size.width - radius, size.height);

    // Bottom side
    path.lineTo(radius, size.height);
    path.quadraticBezierTo(0, size.height, 0, size.height - radius);

    // Left side
    path.lineTo(0, arrowHeight + radius);
    path.quadraticBezierTo(0, arrowHeight, radius, arrowHeight);

    path.close();

    // Draw fill
    canvas.drawPath(path, fillPaint);

    // Draw border
    canvas.drawPath(path, borderPaint);
    // if (hasCloseButton) {
    //   final closeX = size.width - 30;
    //   final closeY = arrowHeight + 10;
    //   const closeSize = 12.0;
    //
    //   final closePaint = Paint()
    //     ..color = borderColor
    //     ..style = PaintingStyle.stroke
    //     ..strokeWidth = 1.5
    //     ..isAntiAlias = true;
    //
    //   canvas.drawLine(
    //     Offset(closeX, closeY),
    //     Offset(closeX + closeSize, closeY + closeSize),
    //     closePaint,
    //   );
    //
    //   canvas.drawLine(
    //     Offset(closeX + closeSize, closeY),
    //     Offset(closeX, closeY + closeSize),
    //     closePaint,
    //   );
    // }
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => true;
}

class _StarClipper extends CustomClipper<Rect> {
  final double fillAmount;

  _StarClipper(this.fillAmount);

  @override
  Rect getClip(Size size) {
    return Rect.fromLTRB(0, 0, size.width * fillAmount, size.height);
  }

  @override
  bool shouldReclip(covariant CustomClipper<Rect> oldClipper) {
    return true;
  }
}
