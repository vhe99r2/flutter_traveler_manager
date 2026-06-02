import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:tmo_institution/core/extension/number_extension.dart';
import 'package:tmo_institution/core/util/Debouncer.dart';
import 'package:tmo_institution/features/collection/collection_sub_collection/data/models/SubCollectionListDataItems.dart';
import 'package:tmo_institution/features/collection/collection_sub_collection/presentation/bloc/sub_collection_list_bloc.dart';
import 'package:tmo_institution/features/collection/collection_sub_collection/presentation/pages/new_sub_collection_pop_up.dart';
import 'package:tmo_institution/widgets/collection/collection_common_action.dart';
import 'package:tmo_institution/widgets/collection/collection_common_list_item.dart';
import 'package:tmo_institution/widgets/data_unavialble_widget.dart';

import '../../../../../core/error/failures.dart';
import '../../../../../core/util/show_snackbar.dart';
import '../../../../dashboard/presentation/bloc/bottom_navigation_bloc.dart';

class SubCollectionScreen extends StatefulWidget {
  static const String name = "SubCollectionLst";

  const SubCollectionScreen({super.key});

  @override
  State<SubCollectionScreen> createState() => _SubCollectionViewScreenState();
}

class _SubCollectionViewScreenState extends State<SubCollectionScreen> {
  final ScrollController _scrollController = ScrollController();
  final TextEditingController _searchController = TextEditingController();
  bool isLoadingMore = false;
  final List<SubCollectionListDataItems> subCollectionList =
      <SubCollectionListDataItems>[];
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
    context.read<SubCollectionListBloc>().add(SubCollectionListGetDataEvent());
    // Add listener to scroll controller for pagination
    _scrollController.addListener(() {
      if (_scrollController.position.pixels ==
          _scrollController.position.maxScrollExtent) {
        if (!isLoadingMore &&
            context.read<SubCollectionListBloc>().totalPage >
                context.read<SubCollectionListBloc>().currentPage) {
          _loadMoreData();
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<SubCollectionListBloc, SubCollectionListState>(
        builder: (context, state) {
      EasyLoading.dismiss();
      if (state is SubCollectionListLoading && subCollectionList.isEmpty) {
        // if (subCollectionList.isEmpty) {
          // EasyLoading.show(status: 'Loading...'.tr());
          return _buildSkeletonView(context);
        // }
      } else if (state is SubCollectionListSuccess) {
        if ((subCollectionList.length + state.response.length) > 10) {
          isLoadingMore = false;
        }
        if (context.read<SubCollectionListBloc>().currentPage == 1) {
          subCollectionList.clear();
        }
        subCollectionList.addAll(state.response);
      } else if (state is CreateSubCollectionSuccess) {
        // if (_searchController.text.isNotEmpty) {
        //   if (state.createdData.subcollection
        //           ?.contains(_searchController.text) ??
        //       false) {
        //     subCollectionList.add(state.createdData);
        //   }
        // } else {
        //   subCollectionList.add(state.createdData);
        // }
        //
        // Timer(const Duration(microseconds: 500), () {
        //   showSnackBar(context, "Sub Collection Created successfully");
        // });
      } else if (state is DeleteSubCollectionSuccess) {
        int index = subCollectionList
            .indexWhere((item) => item.id?.toInt() == state.deleteId);
        if (index > -1) {
          subCollectionList.removeAt(index);
        }
      }
      return mainUi(context);
    }, listener: (context, state) {
      if (state is UpdateSubCollectionSuccess) {
        int? findIndex =
            subCollectionList.indexWhere((obj) => obj.id == state.updateId);
        if (findIndex != -1) {
          subCollectionList[findIndex] = state.createdData;
          if (context.read<SubCollectionListBloc>().selectedItem?.id ==
              subCollectionList[findIndex].id) {
            context.read<SubCollectionListBloc>().selectedItem =
                state.createdData;
          }
        }
      } else if (state is DeleteSubCollectionSuccess) {
        showSnackBar(context, "msg_deleted_successfully".tr());
      } else if (state is SubCollectionListFail) {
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
              )),
          20.heightBox,
          Column(
            children: [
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
              Align(
                alignment: Alignment.centerLeft,
                child: Skeletonizer(
                    child: Text(
                  "Subcollections",
                  style: TextStyle(fontSize: 22),
                )),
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
    var isShowingLoading = context.read<SubCollectionListBloc>().totalPage >
        context.read<SubCollectionListBloc>().currentPage;
    return Scaffold(
        body: SafeArea(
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
                  child: Text("label_header_sub_collection".tr(),
                      style: Theme.of(context)
                          .textTheme
                          .titleSmall
                          ?.copyWith(fontWeight: FontWeight.w600)),
                ),
                (subCollectionList.isEmpty && !isLoadingMore)
                    ? const DataUnavialbleWidget()
                    : Expanded(
                        child: Container(
                          color: Theme.of(context).appBarTheme.backgroundColor,
                          child: ListView.separated(
                            controller: _scrollController,
                            itemCount: subCollectionList.length +
                                (isShowingLoading ? 1 : 0),
                            itemBuilder: (context1, index) {
                              if (index < subCollectionList.length) {
                                return CollectionCommonListItem(
                                  itemId: subCollectionList[index].id?.toInt(),
                                  itemName:
                                      subCollectionList[index].subcollection,
                                  index: index,
                                  onTap: () {
                                    if (!context
                                        .read<BottomNavigationBloc>()
                                        .isSelectedBack)
                                      context.pop(
                                          subCollectionList[index].toJson());
                                  },
                                  onLongPress: () {
                                    CollectionCommonAction.showActionSheet(
                                        context,
                                        context1,
                                        index,
                                        context
                                                .read<SubCollectionListBloc>()
                                                .selectedItem
                                                ?.id ==
                                            subCollectionList[index].id,
                                        editData,
                                        deleteData);
                                  },
                                  isSelected: context
                                          .read<SubCollectionListBloc>()
                                          .selectedItem
                                          ?.id ==
                                      subCollectionList[index]
                                          .id, // Check if the item is selected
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
                      ),
              ])),
    ));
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
                  context.read<BottomNavigationBloc>().isSelectedBack = false;
                  context.pop(context
                      .read<SubCollectionListBloc>()
                      .selectedItem
                      ?.toJson());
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
          Align(
            alignment: Alignment.centerRight,
            child: Padding(
              padding: const EdgeInsets.only(right: 10),
              child: TextButton(
                onPressed: () {
                  showSubCollectionViewPopup(context);
                },
                style: TextButton.styleFrom(
                  padding: EdgeInsets.zero, // Remove padding
                  minimumSize: const Size(
                      0, 0), // Set the minimum size to match the icon size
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
            ),
          ),
        ],
      ),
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
              context.read<SubCollectionListBloc>().totalPage = 1;
              context.read<SubCollectionListBloc>().currentPage = 1;
              context.read<SubCollectionListBloc>().search = value;
              context
                  .read<SubCollectionListBloc>()
                  .add(SubCollectionListGetDataEvent());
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
                      context.read<SubCollectionListBloc>().totalPage = 1;
                      context.read<SubCollectionListBloc>().currentPage = 1;
                      context.read<SubCollectionListBloc>().search = "";
                      context
                          .read<SubCollectionListBloc>()
                          .add(SubCollectionListGetDataEvent());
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

  void showSubCollectionViewPopup(BuildContext context,
      {SubCollectionListDataItems? editObj}) async {
    final collectionViewPopupBloc =
        BlocProvider.of<SubCollectionListBloc>(context);
    final result = await showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return BlocProvider.value(
          value: collectionViewPopupBloc,
          child: NewSubCollectionViewPopUp(editObj),
        );
      },
    );
    if (result != null) {
      context.read<SubCollectionListBloc>().currentPage = 1;
      context.read<SubCollectionListBloc>().search = "";
      context
          .read<SubCollectionListBloc>()
          .add(SubCollectionListGetDataEvent());
    }
  }

  void _loadMoreData() {
    setState(() {
      isLoadingMore = true;
    });

    // Dispatch the event to load more categories
    context.read<SubCollectionListBloc>().currentPage += 1;
    context.read<SubCollectionListBloc>().add(SubCollectionListGetDataEvent());
  }

  void editData(int index) async {
    showSubCollectionViewPopup(context, editObj: subCollectionList[index]);
    print("Edit clicked");
  }

  void deleteData(int index) {
    context.read<SubCollectionListBloc>().add(DeleteSubCollectionEvent(
        subCollectionList[index], subCollectionList[index].id?.toInt() ?? 0));
    //  subCollectionList.removeAt(index);
  }
}
