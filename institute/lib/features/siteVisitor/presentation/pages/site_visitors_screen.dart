

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:go_router/go_router.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:tmo_institution/core/extension/number_extension.dart';
import 'package:tmo_institution/features/siteVisitor/data/models/site_visitor_data.dart';
import 'package:tmo_institution/features/siteVisitor/presentation/bloc/site_visitor_bloc.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/util/Debouncer.dart';
import '../../../../core/util/show_snackbar.dart';
import '../../../../widgets/collection/collection_common_list_item.dart';
import '../../../../widgets/data_unavialble_widget.dart';
import '../widgets/site_visitor_list_item.dart';


class SiteVisitorsScreen extends StatefulWidget {

  static const String name = "SiteVisitor";
  const SiteVisitorsScreen({super.key});

  @override
  State<SiteVisitorsScreen> createState() => _SiteVisitorsScreenState();
}

class _SiteVisitorsScreenState extends State<SiteVisitorsScreen> {

  final ScrollController _scrollController = ScrollController();
  final TextEditingController _searchController = TextEditingController();
  bool isLoadingMore = false;
  final List<SiteVisitorData> collectionLocationList = <SiteVisitorData>[];
  final _debouncer = Debouncer(milliseconds: 1000);

  @override
  void dispose() {
    _scrollController.dispose();
    EasyLoading.dismiss();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    context.read<SiteVisitorBloc>().add(GetSiteVisitorEvent());
    // Add listener to scroll controller for pagination
    _scrollController.addListener(() {
      if (_scrollController.position.pixels ==
          _scrollController.position.maxScrollExtent) {
        if (!isLoadingMore &&
            context.read<SiteVisitorBloc>().totalPage >
                context.read<SiteVisitorBloc>().currentPage) {
          _loadMoreData();
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<SiteVisitorBloc,
        SiteVisitorState>(builder: (context, state) {
      EasyLoading.dismiss();
      if (state is SiteVisitorLoading && collectionLocationList.isEmpty) {
        // if (collectionLocationList.isEmpty) {
          // EasyLoading.show(status: 'Loading...'.tr());
          return _buildSkeletonView(context);
        // }
      } else if (state is GetSiteVisitorSuccess) {
        if ((collectionLocationList.length + state.response.data!.items!.length) > 10) {
          isLoadingMore = false;
        }
        if (context.read<SiteVisitorBloc>().currentPage == 1) {
          collectionLocationList.clear();
        }

        collectionLocationList.addAll(state.response.data!.items!);
      }
      return mainUi(context);
    }, listener: (context, state) {
       if (state is SiteVisitorFailure) {
        try {
          if (state.failure is ExceptionFailure) {
            showSnackBar(context, state.failure.props.first.toString());
            //EasyLoading.showError(state.failure.props.first.toString());
          } else if (state.failure is NetworkFailure) {
            showSnackBarNoInternet(context);

          } else if (state.failure is CacheFailure) {
            print(" CacheFailure no token");
          }
        } catch (e) {
          print("Exception no token");
        }
      }
    });
  }

  Widget _buildSkeletonView(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: EdgeInsets.only(left: 10, right: 10),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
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
                      ],
                    ),
                    Skeletonizer(
                        child: Container(
                          height: 30,
                          width: 20,
                          color: Colors.white,
                        )),
                  ],
                ),
              ),
              20.heightBox,
              Column(
                children: [
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Skeletonizer(
                        child: Text(
                          "Site Visitors",
                          style: TextStyle(fontSize: 20),
                        )),
                  ),
                  const SizedBox(height: 20),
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
                  Skeletonizer(
                    child: ListView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: 15,
                      itemBuilder: (context, index) => Column(
                        children: [
                          Container(
                            height: 55,
                            width: double.infinity,
                            color: Colors.white,
                          ),
                          const SizedBox(height: 5),
                        ],
                      ),
                    ),
                  )
                ],
              ),
            ],
          )),
    );
  }


  Widget mainUi(BuildContext context) {
    var isShowingLoading = context.read<SiteVisitorBloc>().totalPage >
        context.read<SiteVisitorBloc>().currentPage;
  //  var isShowingLoading=false;
    return SafeArea(
      child: Container(
          color: Theme.of(context).appBarTheme.backgroundColor,
          child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                customHeader(),
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 5, 16, 16),
                  child: Text("label_org_dashboard_site_visitors".tr(),
                      style: Theme.of(context)
                          .textTheme
                          .titleSmall
                          ?.copyWith(fontSize: 16,fontWeight: FontWeight.w600)),
                ),
                searchBar(),
               10.heightBox,
                Padding(
                  padding: const EdgeInsets.fromLTRB(25, 0, 10, 10),
                  child: buildSortableRow(context),
                ),
                (collectionLocationList.isEmpty && !isLoadingMore)
                    ? const DataUnavialbleWidget()
                    : Expanded(
                  child: ListView.separated(
                    controller: _scrollController,
                    itemCount: collectionLocationList.length +
                        (isShowingLoading ? 1 : 0),
                    itemBuilder: (context1, index) {
                      if (index < collectionLocationList.length) {
                        return SiteVisitorListItem(
                          itemId:
                          collectionLocationList[index].id?.toInt(),
                          itemName:
                          collectionLocationList[index].photoAlbumName??"",
                          index: index,
                          onTap: () {
                          },
                          visitorCount: collectionLocationList[index].count?.userVisitedTmoSites??0
                          // Check if the item is selected
                        );
                      } else {
                        return const Center(
                          child: Padding(
                            padding: EdgeInsets.all(8.0),
                            child: CircularProgressIndicator(),
                          ),
                        );
                      }
                    },
                    separatorBuilder: (context, index) {
                      return const Divider(
                        height: 2,
                        color: Colors.transparent,
                      );
                    },
                  ),
                ),
              ])),
    );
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
              context.read<SiteVisitorBloc>().totalPage = 1;
              context.read<SiteVisitorBloc>().currentPage = 1;
              context.read<SiteVisitorBloc>().search = value;
              context.read<SiteVisitorBloc>().add(GetSiteVisitorEvent());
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
                 context.read<SiteVisitorBloc>().totalPage = 1;
                context.read<SiteVisitorBloc>().currentPage = 1;
               context.read<SiteVisitorBloc>().search = "";
                context.read<SiteVisitorBloc>().add(GetSiteVisitorEvent());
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
                        size: 18, // Adjust size as per your requirement
                      ),
                    ),
                    Positioned(
                      left: 14, // Offset text a bit to overlap with the icon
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

        ],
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
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        sortableItem("site_name".tr()),
        sortableItem("visitor_count".tr()),
      ],
    );
  }
  void _loadMoreData() {
    setState(() {
      isLoadingMore = true;
    });
    // Dispatch the event to load more categories
   context.read<SiteVisitorBloc>().currentPage += 1;
    context.read<SiteVisitorBloc>().add(GetSiteVisitorEvent());
  }
}
