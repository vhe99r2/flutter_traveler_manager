import 'dart:core';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:go_router/go_router.dart';
import 'package:tmo/core/extension/number_extension.dart';
import 'package:tmo/featuers/explore/data/models/tmo_site_near_by_items.dart';
import 'package:tmo/featuers/siteVisited/presentation/bloc/visited_bloc.dart';
import '../../../../../core/util/show_snackbar.dart';
import '../../../../core/util/Debouncer.dart';
import '../../../../widgets/data_unavialble_widget.dart';
import '../../../explore/presentation/widgets/site_item_custom_widget.dart';
import '../../../sitePreview/presentation/pages/site_preview_details.dart';

class SiteVisitedScreen extends StatefulWidget {
  const SiteVisitedScreen({super.key});

  static const String name = "SitesVisited";

  @override
  State<SiteVisitedScreen> createState() => _SiteVisitedScreenState();
}

class _SiteVisitedScreenState extends State<SiteVisitedScreen> {
  final ScrollController _scrollController = ScrollController();
  final TextEditingController _searchController = TextEditingController();
  bool isLoadingMore = false;
  List<TmoSiteNearByItems> favoriteItemList = <TmoSiteNearByItems>[];
  final _debouncer = Debouncer(milliseconds: 1500);

  @override
  void dispose() {
    _scrollController.dispose();
    _searchController.dispose();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    context.read<VisitedBloc>().add(LoadVisitedSitesEvent());
    _scrollController.addListener(() {
      if (_scrollController.position.pixels == _scrollController.position.maxScrollExtent) {
        if (!isLoadingMore && context.read<VisitedBloc>().totalPage > context.read<VisitedBloc>().currentPage) {
          _loadMoreData();
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<VisitedBloc, VisitedState>(
      builder: (context, state) {
        EasyLoading.dismiss();
        if (state is VisitedLoading) {
          EasyLoading.show(status: 'Loading...');
        } else if (state is VisitedLoaded) {
          if ((favoriteItemList.length + state.sites.length) > 10) {
            isLoadingMore = false;
          }
          if (context.read<VisitedBloc>().currentPage == 1) {
            favoriteItemList.clear();
          }
          favoriteItemList.addAll(state.sites);
        } else if (state is VisitedError) {
          // showSnackBar(context, state.message);
        }

        return mainUi(context);
      },
      listener: (context, state) {
        if (state is VisitedError) {
          showSnackBar(context, state.message);
        }
      },
    );
  }

  Widget mainUi(BuildContext context) {
    // var isShowingLoading = context.read<FavouritesBloc>().hasMorePages();
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).appBarTheme.backgroundColor,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Theme.of(context).iconTheme.color),
          onPressed: () {
            Navigator.of(context).pop();
          },
        ),
        title: Text(
          'sites_visited'.tr(), // Replace with your actual screen name
          style: Theme.of(context).textTheme.bodySmall?.copyWith(fontWeight: FontWeight.w700),
        ),
        centerTitle: true,
      ),
      body: SafeArea(
        child: Column(
          children: [
            16.heightBox,
            searchBar(),
            (favoriteItemList.isEmpty)
                ? const DataUnavialbleWidget()
                : Expanded(
                    child: ListView.builder(
                      controller: _scrollController,
                      itemCount: favoriteItemList.length,
                      itemBuilder: (context, index) {
                        return InkWell(
                          onTap: () {
                            context.pushNamed(SitePreviewDetails.name,
                                queryParameters: {
                                  'id': favoriteItemList[index].tmoSiteId.toString()
                                });
                          },
                          child: Card(
                            elevation: 4,
                            margin: const EdgeInsets.symmetric(vertical: 4, horizontal: 4),
                            color: Colors.white,
                            child: Container(
                              padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 2),
                              child: SiteItemCustomWidget(
                                imageLink: favoriteItemList[index].imageLink ?? "",
                                siteName: "${favoriteItemList[index].photoAlbumName}",
                                siteLocation: "${favoriteItemList[index].albumLocation}",
                                isAudio: favoriteItemList[index].audioLink != null,
                                isDoc: true,
                                isQr: true,
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
          ],
        ),
      ),
    );
  }

  Padding searchBar() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 5, 16, 16),
      child: SizedBox(
        height: 40,
        child: TextField(
          cursorColor: Theme.of(context).textTheme.bodySmall?.color,
          controller: _searchController,
          style: Theme.of(context).textTheme.titleSmall?.copyWith(fontSize: 18),
          onChanged: (value) {
            _debouncer.run(() {
              context.read<VisitedBloc>().totalPage = 1;
              context.read<VisitedBloc>().currentPage = 1;
              context.read<VisitedBloc>().search = value;
              context.read<VisitedBloc>().add(LoadVisitedSitesEvent());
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
                      context.read<VisitedBloc>().totalPage = 1;
                      context.read<VisitedBloc>().currentPage = 1;
                      context.read<VisitedBloc>().search = "";
                      context.read<VisitedBloc>().add(LoadVisitedSitesEvent());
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

  void _loadMoreData() {
    setState(() {
      isLoadingMore = true;
    });
    // Dispatch the event to load more categories
    context.read<VisitedBloc>().currentPage += 1;
    context.read<VisitedBloc>().add(LoadVisitedSitesEvent());
  }
}
