import 'dart:async';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:tmo_institution/core/extension/number_extension.dart';
import 'package:tmo_institution/core/util/Debouncer.dart';
import 'package:tmo_institution/features/collection/collection_category/data/models/createCategory/CreateCategoryData.dart';
import 'package:tmo_institution/features/collection/collection_category/presentation/bloc/collection_category_bloc.dart';
import 'package:tmo_institution/features/collection/collection_category/presentation/pages/new_category_pop_up.dart';
import 'package:tmo_institution/widgets/collection/collection_common_action.dart';
import 'package:tmo_institution/widgets/collection/collection_common_list_item.dart';
import 'package:tmo_institution/widgets/data_unavialble_widget.dart';
import '../../../../../core/error/failures.dart';
import '../../../../../core/services/user_session_service.dart';
import '../../../../../core/util/show_snackbar.dart';
import '../../../../dashboard/presentation/bloc/bottom_navigation_bloc.dart';

class CategoryListScreen extends StatefulWidget {
  static const String name = "CategoryList";

  const CategoryListScreen({super.key});

  @override
  State<CategoryListScreen> createState() => _CategoryListScreenState();
}

class _CategoryListScreenState extends State<CategoryListScreen> {
  final ScrollController _scrollController = ScrollController();
  final TextEditingController _searchController = TextEditingController();
  bool isLoadingMore = false;
  final List<CreateCategoryData> categoryList = <CreateCategoryData>[];
  final _debouncer = Debouncer(milliseconds: 1000);

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    context.read<CollectionCategoryBloc>().add(GetCategoryListDataEvent());

    // Add listener to scroll controller for pagination
    _scrollController.addListener(() {
      if (_scrollController.position.pixels ==
          _scrollController.position.maxScrollExtent) {
        if (!isLoadingMore &&
            context.read<CollectionCategoryBloc>().totalPage >
                context.read<CollectionCategoryBloc>().currentPage) {
          _loadMoreData();
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<CollectionCategoryBloc, CollectionCategoryState>(
        builder: (context, state) {
      EasyLoading.dismiss();
      if (state is CategoryListLoading && categoryList.isEmpty) {
        // if (categoryList.isEmpty) {
          // EasyLoading.show(status: 'Loading...'.tr());
          return _buildSkeletonView(context);
        // }
      } else if (state is CategoryListSuccess) {
        if ((categoryList.length + state.response.length) > 10) {
          isLoadingMore = false;
        }
        if (context.read<CollectionCategoryBloc>().currentPage == 1) {
          categoryList.clear();
        }
        categoryList.addAll(state.response);
      } else if (state is CreateCategorySuccess) {
        Timer(const Duration(microseconds: 500), () {
          context.read<CollectionCategoryBloc>().currentPage = 1;
          context.read<CollectionCategoryBloc>().search = "";
          context
              .read<CollectionCategoryBloc>()
              .add(GetCategoryListDataEvent());
        });
      }
      return mainUi(context);
    }, listener: (context, state) {
      if (state is UpadteCategorySuccess) {
        EasyLoading.dismiss();
        int? findIndex =
            categoryList.indexWhere((obj) => obj.id == state.updateId);
        if (findIndex != -1) {
          categoryList[findIndex] = state.updatedData;
          if (context.read<CollectionCategoryBloc>().selectedItem?.id ==
              categoryList[findIndex].id) {
            context.read<CollectionCategoryBloc>().selectedItem =
                state.updatedData;
          }
        }
      } else if (state is DeleteCategorySuccess) {
        int index = categoryList
            .indexWhere((item) => item.id?.toInt() == state.deleteId);
        if (index > -1) {
          categoryList.removeAt(index);
        }
        showSnackBar(context, "Deleted successfully");
      }else if (state is CategoryListFail) {
        EasyLoading.dismiss();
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
                          "Category",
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


  Widget customHeader() {
    return SizedBox(
      height: 54,
      child: Stack(
        children: [
          SizedBox(
            width: 80,
            child: TextButton(
                onPressed: () {
                  GetIt.instance.get<UserSessionService>().isDisableBack=false;
                  context.pop(context
                      .read<CollectionCategoryBloc>()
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
                  showNewCategoryViewPopUp(context);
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

  Widget mainUi(BuildContext context) {
    var isShowingLoading = context.read<CollectionCategoryBloc>().totalPage >
        context.read<CollectionCategoryBloc>().currentPage;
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
                  child: Text("label_header_category".tr(),
                      style: Theme.of(context)
                          .textTheme
                          .titleSmall
                          ?.copyWith(fontWeight: FontWeight.w600)),
                ),
                (categoryList.isEmpty && !isLoadingMore)
                    ? const DataUnavialbleWidget()
                    : Expanded(
                        child: ListView.separated(
                          controller: _scrollController,
                          itemCount:
                              categoryList.length + (isShowingLoading ? 1 : 0),
                          itemBuilder: (context1, index) {
                            if (index < categoryList.length) {
                              return CollectionCommonListItem(
                                itemId: categoryList[index].id?.toInt(),
                                itemName: categoryList[index].category,
                                index: index,
                                onTap: () {
                                    if(GetIt.instance.get<UserSessionService>().isDisableBack!=true) {
                                      context.pop(categoryList[index].toJson());
                                    }

                                },
                                onLongPress: () {
                                  CollectionCommonAction.showActionSheet(
                                      context,
                                      context1,
                                      index,
                                      context
                                              .read<CollectionCategoryBloc>()
                                              .selectedItem
                                              ?.id ==
                                          categoryList[index].id,
                                      editData,
                                      deleteData);
                                },
                                isSelected: context
                                        .read<CollectionCategoryBloc>()
                                        .selectedItem
                                        ?.id ==
                                    categoryList[index]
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
              ])),
    );
  }

  void showNewCategoryViewPopUp(BuildContext context,
      {CreateCategoryData? editObj}) async {
    final collectionViewPopupBloc =
        BlocProvider.of<CollectionCategoryBloc>(context);
    final result = await showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return BlocProvider.value(
          value: collectionViewPopupBloc,
          child: NewCategoryViewPopUp(editObj),
        );
      },
    );
    if (result != null) {
      context.read<CollectionCategoryBloc>().currentPage = 1;
      context.read<CollectionCategoryBloc>().search = "";
      context.read<CollectionCategoryBloc>().add(GetCategoryListDataEvent());
    }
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
              context.read<CollectionCategoryBloc>().totalPage = 1;
              context.read<CollectionCategoryBloc>().currentPage = 1;
              context.read<CollectionCategoryBloc>().search = value;
              context
                  .read<CollectionCategoryBloc>()
                  .add(GetCategoryListDataEvent());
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
                      context.read<CollectionCategoryBloc>().totalPage = 1;
                      context.read<CollectionCategoryBloc>().currentPage = 1;
                      context.read<CollectionCategoryBloc>().search = "";
                      context
                          .read<CollectionCategoryBloc>()
                          .add(GetCategoryListDataEvent());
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
    context.read<CollectionCategoryBloc>().currentPage += 1;
    context.read<CollectionCategoryBloc>().add(GetCategoryListDataEvent());
  }

  void editData(int index) async {
    showNewCategoryViewPopUp(context, editObj: categoryList[index]);
    print("Edit clicked");
  }

  void deleteData(int index) {
    context
        .read<CollectionCategoryBloc>()
        .add(DeleteCategoryEvent(categoryList[index].id?.toInt() ?? 0));
    // categoryList.removeAt(index);
  }
}
