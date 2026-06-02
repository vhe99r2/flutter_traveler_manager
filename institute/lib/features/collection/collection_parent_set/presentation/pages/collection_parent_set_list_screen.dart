import 'dart:async';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:go_router/go_router.dart';
import 'package:tmo_institution/core/extension/color_code_extension.dart';
import 'package:tmo_institution/core/util/Debouncer.dart';
import 'package:tmo_institution/features/collection/collection_parent_set/data/models/CollectionParentSetListDataItem.dart';
import 'package:tmo_institution/features/collection/collection_parent_set/presentation/bloc/collection_parent_set_bloc.dart';
import 'package:tmo_institution/widgets/common_class.dart';
import '../../../../../core/error/failures.dart';
import '../../../../../core/util/show_snackbar.dart';
import '../../../../../widgets/data_unavialble_widget.dart';

class CollectionParentSetListScreen extends StatefulWidget {
  static const String name = "ParentSetList";
  const CollectionParentSetListScreen({super.key});

  @override
  State<CollectionParentSetListScreen> createState() =>
      _CollectionParentSetListScreenState();
}

class _CollectionParentSetListScreenState
    extends State<CollectionParentSetListScreen> {
  final ScrollController _scrollController = ScrollController();
  final TextEditingController _searchController = TextEditingController();
  bool isLoadingMore = false;
  final List<ParentSetListDataItem> parentSetList = <ParentSetListDataItem>[];
  final _debouncer = Debouncer(milliseconds: 1000);

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    context.read<CollectionParentSetBloc>().add(GetParentSetListDataEvent());

    // Add listener to scroll controller for pagination
    _scrollController.addListener(() {
      if (_scrollController.position.pixels ==
          _scrollController.position.maxScrollExtent) {
        if (!isLoadingMore &&
            context.read<CollectionParentSetBloc>().totalPage >
                context.read<CollectionParentSetBloc>().currentPage) {
          _loadMoreData();
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<CollectionParentSetBloc, CollectionParentSetState>(
        builder: (context, state) {
      EasyLoading.dismiss();
      if (state is ParentSetListLoading) {
        if (parentSetList.isEmpty) {
          EasyLoading.show(status: 'Loading...'.tr());
        }
      } else if (state is ParentSetListSuccess) {
        if ((parentSetList.length + state.response.length) > 10) {
          isLoadingMore = false;
        }
        if (context.read<CollectionParentSetBloc>().currentPage == 1) {
          parentSetList.clear();
        }
        parentSetList.addAll(state.response);
      } else if (state is CreateParentSetSuccess) {
        if (_searchController.text.isNotEmpty) {
          if (state.createdData.name?.contains(_searchController.text) ??
              false) {
            parentSetList.add(state.createdData);
          }
        } else {
          parentSetList.add(state.createdData);
        }
        Timer(const Duration(microseconds: 500), () {
          showSnackBar(context, "parentset_created_successfully".tr());
        });
      }
      return mainUi(context);
    }, listener: (context, state) {
      if (state is ParentSetListFail) {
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
          // Align(
          //   alignment: Alignment.centerRight,
          //   child: Padding(
          //     padding: const EdgeInsets.only(right: 10),
          //     child: TextButton(
          //       onPressed: () {
          //         showNewParentSetViewPopUp(context);
          //       },
          //       style: TextButton.styleFrom(
          //         padding: EdgeInsets.zero, // Remove padding
          //         minimumSize: const Size(
          //             0, 0), // Set the minimum size to match the icon size
          //       ),
          //       child: const SizedBox(
          //         width: 30,
          //         height: 30,
          //         child: Icon(
          //           Icons.add,
          //           color: Colors.blue,
          //         ),
          //       ),
          //     ),
          //   ),
          // ),
        ],
      ),
    );
  }

  Widget mainUi(BuildContext context) {
    var isShowingLoading = context.read<CollectionParentSetBloc>().totalPage >
        context.read<CollectionParentSetBloc>().currentPage;
    return SafeArea(
      child: Container(
          color: Theme.of(context).appBarTheme.backgroundColor,
          child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                customHeader(),
                searchBar(),
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 5, 16, 16),
                  child: Text("parent_set".tr(),
                      style: Theme.of(context)
                          .textTheme
                          .titleSmall
                          ?.copyWith(fontWeight: FontWeight.w600)),
                ),
                (parentSetList.isEmpty)
                    ? const DataUnavialbleWidget()
                    : Expanded(
                        child: ListView.separated(
                          controller: _scrollController,
                          itemCount:
                              parentSetList.length + (isShowingLoading ? 1 : 0),
                          itemBuilder: (context, index) {
                            if (index < parentSetList.length) {
                              return GestureDetector(
                                onTap: () {
                                  context.pop(parentSetList[index].toJson());
                                },
                                child: Container(
                                  color: CommonClass.getColorForIndex(
                                      context, index),
                                  padding:
                                      const EdgeInsets.fromLTRB(25, 16, 25, 16),
                                  child: Row(
                                    children: [
                                      Text(
                                        parentSetList[index].id.toString(),
                                        style: TextStyle(
                                          fontSize: 15,
                                          color: HexColor.fromHex("#8E8E93"),
                                        ),
                                      ),
                                      const SizedBox(width: 20),
                                      Expanded(
                                        child: Text(
                                          parentSetList[index].name ?? "",
                                          style: Theme.of(context)
                                              .textTheme
                                              .labelLarge,
                                        ),
                                      ),
                                      // Check if this item is the selected one
                                      if (context
                                              .read<CollectionParentSetBloc>()
                                              .selectedItem
                                              ?.id ==
                                          parentSetList[index].id)
                                        const Icon(
                                          Icons.check, // The tick mark icon
                                          color: Colors
                                              .blue, // You can customize the color of the tick
                                          size: 25,
                                        ),
                                    ],
                                  ),
                                ),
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

  void showNewParentSetViewPopUp(BuildContext context) {
    final collectionViewPopupBloc =
        BlocProvider.of<CollectionParentSetBloc>(context);
    // showModalBottomSheet(
    //   context: context,
    //   isScrollControlled: true,
    //   backgroundColor: Colors.transparent,
    //   builder: (context) {
    //     return BlocProvider.value(
    //       value: collectionViewPopupBloc,
    //       child: NewParentSetViewPopUp(),
    //     );
    //   },
    // );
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
              context.read<CollectionParentSetBloc>().totalPage = 1;
              context.read<CollectionParentSetBloc>().currentPage = 1;
              context.read<CollectionParentSetBloc>().search = value;
              context
                  .read<CollectionParentSetBloc>()
                  .add(GetParentSetListDataEvent());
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
                      context.read<CollectionParentSetBloc>().totalPage = 1;
                      context.read<CollectionParentSetBloc>().currentPage = 1;
                      context.read<CollectionParentSetBloc>().search = "";
                      context
                          .read<CollectionParentSetBloc>()
                          .add(GetParentSetListDataEvent());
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
    context.read<CollectionParentSetBloc>().currentPage += 1;
    context.read<CollectionParentSetBloc>().add(GetParentSetListDataEvent());
  }
}
