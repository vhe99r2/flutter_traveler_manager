import 'dart:core';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:go_router/go_router.dart';
import 'package:tmo/core/extension/number_extension.dart';
import 'package:tmo/featuers/explore/data/models/tmo_site_near_by_items.dart';
import 'package:tmo/featuers/favorites/presentation/bloc/favourites_bloc.dart';
import '../../../../../core/util/show_snackbar.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/util/Debouncer.dart';
import '../../../../widgets/data_unavialble_widget.dart';
import '../../../dashboard/presentation/bloc/bottom_navigation_bloc.dart';
import '../../../explore/presentation/widgets/site_item_custom_widget.dart';
import '../../../sitePreview/presentation/pages/site_preview_details.dart';

class FavoritesScreen extends StatefulWidget {
  const FavoritesScreen({super.key});

  static const String name = "Favorites";

  @override
  State<FavoritesScreen> createState() => FavoritesScreenState();
}

class FavoritesScreenState extends State<FavoritesScreen> {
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
    context.read<FavouritesBloc>().add(LoadFavoriteSites());
    _scrollController.addListener(() {
      if (_scrollController.position.pixels ==
          _scrollController.position.maxScrollExtent) {
        if (!isLoadingMore &&
            context.read<FavouritesBloc>().totalPage >
                context.read<FavouritesBloc>().currentPage) {
          _loadMoreData();
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<FavouritesBloc, FavouritesState>(
      builder: (context, state) {
        EasyLoading.dismiss();
        if (state is FavouritesLoading) {
         EasyLoading.show(status: 'Loading...');
        } else if (state is FavouritesLoaded) {
          if ((favoriteItemList.length + state.sites.length) > 10) {
            isLoadingMore = false;
          }
          if (context.read<FavouritesBloc>().currentPage == 1) {
            favoriteItemList.clear();
          }
          favoriteItemList.addAll(state.sites);
        } else if (state is FavouritesError) {
          // showSnackBar(context, state.message);
        }

        return mainUi(context);
      },
      listener: (context, state) {
        if (state is FavouritesError) {
          showSnackBar(context, state.message);
          if (state.failure is ExceptionFailure) {
            showSnackBar(context, state.failure.props.first.toString());
          } else if (state.failure is NetworkFailure) {
            showSnackBar(context,
                "No Internet Available, Please check your internet connection");
          } else if (state.failure is CacheFailure) {

          }
          if(state.message.contains("Unauthorized")){

          }


        }
      },
    );
  }



  void unAuthorized(){
   // context.read<BottomNavigationBloc>.a
  }

  Widget mainUi(BuildContext context) {
    // var isShowingLoading = context.read<FavouritesBloc>().hasMorePages();
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).appBarTheme.backgroundColor,
        leading: IconButton(
          icon:
              Icon(Icons.arrow_back, color: Theme.of(context).iconTheme.color),
          onPressed: () {
            Navigator.of(context).pop();
          },
        ),
        title: Text(
          'favorites'.tr(), // Replace with your actual screen name
          style: Theme.of(context)
              .textTheme
              .bodySmall
              ?.copyWith(fontWeight: FontWeight.bold),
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
                                }
                            );

                          },
                          child: Card(
                            elevation: 4,
                            color: Colors.white,
                            child: Container(
                              padding: EdgeInsets.symmetric(vertical: 4),
                              child: SiteItemCustomWidget(
                                imageLink:
                                    favoriteItemList[index].imageLink ?? "",
                                siteName:
                                    "${favoriteItemList[index].photoAlbumName}",
                                siteLocation:
                                    "${favoriteItemList[index].createdByOrg}",
                                isAudio:

                                    favoriteItemList[index].audioLink != null,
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
          cursorColor: Theme.of(context).textTheme.bodySmall?.color, // <-- Add this
          controller: _searchController,
          style: Theme.of(context).textTheme.titleSmall?.copyWith(fontSize: 18),
          onChanged: (value) {
            _debouncer.run(() {
              context.read<FavouritesBloc>().totalPage = 1;
              context.read<FavouritesBloc>().currentPage = 1;
              context.read<FavouritesBloc>().search=value;
              context.read<FavouritesBloc>().add(LoadFavoriteSites());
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
                      context.read<FavouritesBloc>().totalPage = 1;
                      context.read<FavouritesBloc>().currentPage = 1;
                      context.read<FavouritesBloc>().search="";
                      context.read<FavouritesBloc>().add(LoadFavoriteSites());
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
  }
}

extension on FavouritesError {
  get failure => null;
}
