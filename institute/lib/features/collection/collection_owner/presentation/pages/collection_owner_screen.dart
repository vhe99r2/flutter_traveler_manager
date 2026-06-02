import 'dart:async';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:tmo_institution/core/util/Debouncer.dart';
import 'package:tmo_institution/features/collection/collection_owner/data/models/CollectionOwnerDataItems.dart';
import 'package:tmo_institution/features/collection/collection_owner/presentation/bloc/collection_owner_bloc.dart';
import 'package:tmo_institution/features/collection/collection_owner/presentation/pages/new_collection_owner_pop_up.dart';
import 'package:tmo_institution/widgets/collection/collection_common_action.dart';
import 'package:tmo_institution/widgets/collection/collection_common_list_item.dart';
import '../../../../../core/error/failures.dart';
import '../../../../../core/util/show_snackbar.dart';
import '../../../../../widgets/data_unavialble_widget.dart';

class CollectionOwnerScreen extends StatefulWidget {
  static const String name = "CollectionOwner";

  const CollectionOwnerScreen({super.key});

  @override
  State<CollectionOwnerScreen> createState() =>
      _CollectionOwnerViewScreenState();
}

class _CollectionOwnerViewScreenState extends State<CollectionOwnerScreen> {
  final ScrollController _scrollController = ScrollController();
  final TextEditingController _searchController = TextEditingController();
  bool isLoadingMore = false;
  final List<CollectionOwnerDataItems> collectionOwnerList =
      <CollectionOwnerDataItems>[];
  final _debouncer = Debouncer(milliseconds: 1000);

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    context.read<CollectionOwnerBloc>().add(CollectionOwnerGetDataEvent());

    // Add listener to scroll controller for pagination
    _scrollController.addListener(() {
      if (_scrollController.position.pixels ==
          _scrollController.position.maxScrollExtent) {
        if (!isLoadingMore &&
            context.read<CollectionOwnerBloc>().totalPage >
                context.read<CollectionOwnerBloc>().currentPage) {
          _loadMoreData();
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<CollectionOwnerBloc, CollectionOwnerState>(
        builder: (context, state) {
      EasyLoading.dismiss();
      if (state is CollectionOwnerLoading) {
        if (collectionOwnerList.isEmpty) {
          EasyLoading.show(status: 'Loading...'.tr());
        }
      } else if (state is CollectionOwnerSuccess) {
        if ((collectionOwnerList.length + state.response.length) > 10) {
          isLoadingMore = false;
        }
        if (context.read<CollectionOwnerBloc>().currentPage == 1) {
          collectionOwnerList.clear();
        }
        collectionOwnerList.addAll(state.response);
      } else if (state is DeleteCollectionOwnerSuccess) {
        int index = collectionOwnerList
            .indexWhere((item) => item.id?.toInt() == state.deleteId);
        if (index > -1) {
          collectionOwnerList.removeAt(index);
        }
      }
      return mainUi(context);
    }, listener: (context, state) {
      if (state is CreateCollectionOwnerSuccess) {
        // if (_searchController.text.isNotEmpty) {
        //   if (state.createdData.name?.contains(_searchController.text) ??
        //       false) {
        //     collectionOwnerList.add(state.createdData);
        //   }
        // } else {
        //   collectionOwnerList.add(state.createdData);
        // }
        // EasyLoading.dismiss();

        Future.delayed(const Duration(milliseconds: 500)).then((_) {
          showSnackBar(context, "owner_created_successfully".tr());
        });
      } else if (state is UpadteCollectionOwnerSuccess) {
        int? findIndex =
            collectionOwnerList.indexWhere((obj) => obj.id == state.updateId);
        if (findIndex != -1) {
          collectionOwnerList[findIndex] = state.updatedData;
        }
      } else if (state is CollectionOwnerFail) {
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

  Widget mainUi(BuildContext context) {
    var isShowingLoading = context.read<CollectionOwnerBloc>().totalPage >
        context.read<CollectionOwnerBloc>().currentPage;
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
                  child: Text("label_owner".tr(),
                      style: Theme.of(context)
                          .textTheme
                          .titleSmall
                          ?.copyWith(fontWeight: FontWeight.w600)),
                ),
                (collectionOwnerList.isEmpty && !isLoadingMore)
                    ? const DataUnavialbleWidget()
                    : Expanded(
                        child: Container(
                          color: Theme.of(context).appBarTheme.backgroundColor,
                          child: ListView.separated(
                            controller: _scrollController,
                            itemCount: collectionOwnerList.length +
                                (isShowingLoading ? 1 : 0),
                            itemBuilder: (context1, index) {
                              if (index < collectionOwnerList.length) {
                                print(
                                    "Id test-->${context.read<CollectionOwnerBloc>().selectedItem?.id == collectionOwnerList[index].id}   ${context.read<CollectionOwnerBloc>().selectedItem?.id} ${collectionOwnerList[index].id} ");

                                return CollectionCommonListItem(
                                  itemId:
                                      collectionOwnerList[index].id?.toInt(),
                                  itemName: collectionOwnerList[index].name,
                                  index: index,
                                  onTap: () {
                                    context.pop(
                                        collectionOwnerList[index].toJson());
                                  },
                                  onLongPress: () {
                                    CollectionCommonAction.showActionSheet(
                                        context,
                                        context1,
                                        index,
                                        context
                                                .read<CollectionOwnerBloc>()
                                                .selectedItem
                                                ?.id ==
                                            collectionOwnerList[index].id,
                                        editData,
                                        deleteData);
                                  },
                                  isSelected: context
                                          .read<CollectionOwnerBloc>()
                                          .selectedItem
                                          ?.id ==
                                      collectionOwnerList[index]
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
          Align(
            alignment: Alignment.centerRight,
            child: Padding(
              padding: const EdgeInsets.only(right: 10),
              child: TextButton(
                onPressed: () {
                  showCollectionOwnerViewPopup(context);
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
              context.read<CollectionOwnerBloc>().totalPage = 1;
              context.read<CollectionOwnerBloc>().currentPage = 1;
              context.read<CollectionOwnerBloc>().search = value;
              context
                  .read<CollectionOwnerBloc>()
                  .add(CollectionOwnerGetDataEvent());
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
                      context.read<CollectionOwnerBloc>().totalPage = 1;
                      context.read<CollectionOwnerBloc>().currentPage = 1;
                      context.read<CollectionOwnerBloc>().search = "";
                      context
                          .read<CollectionOwnerBloc>()
                          .add(CollectionOwnerGetDataEvent());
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

  void showCollectionOwnerViewPopup(BuildContext context,
      {CollectionOwnerDataItems? editObj}) async {
    final collectionViewPopupBloc =
        BlocProvider.of<CollectionOwnerBloc>(context);
    final result = await showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return BlocProvider.value(
          value: collectionViewPopupBloc,
          child: NewCollectionOwnerViewPopUp(editObj),
        );
      },
    );

    if (result != null) {
      _searchController.clear();
      context.read<CollectionOwnerBloc>().currentPage = 1;
      context.read<CollectionOwnerBloc>().search = "";
      context.read<CollectionOwnerBloc>().add(CollectionOwnerGetDataEvent());
    }
  }

  void _loadMoreData() {
    setState(() {
      isLoadingMore = true;
    });

    // Dispatch the event to load more categories
    context.read<CollectionOwnerBloc>().currentPage += 1;
    context.read<CollectionOwnerBloc>().add(CollectionOwnerGetDataEvent());
  }

  void editData(int index) async {
    showCollectionOwnerViewPopup(context, editObj: collectionOwnerList[index]);
    print("Edit clicked");
  }

  void deleteData(int index) {
    context.read<CollectionOwnerBloc>().add(DeleteCollectionOwnerEvent(
        collectionOwnerList[index].id?.toInt() ?? 0));
    // collectionOwnerList.removeAt(index);
  }
}
